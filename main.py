import flask
from flask import Flask, render_template ,session ,redirect
from flask_sqlalchemy import SQLAlchemy
from datetime import datetime
# from mysql.connector import *
import json
from flask_mail import Mail
import os
from werkzeug.utils import secure_filename
import math

local_server = True

with open('config.json','r') as o:
    params = json.load(o)["params"]

app = Flask(__name__)
app.secret_key = 'TanMayee30'
app.config['UPLOAD_FOLDER'] = params['upload_location']
app.config.update(
    MAIL_SERVER = 'smtp.gmail.com',
    MAIL_PORT = '465',
    MAIL_USE_SSL = True,
    MAIL_USERNAME = params['gmail-user'],
    MAIL_PASSWORD = params['gmail-password']
)
mail = Mail(app)

app.config["SQLALCHEMY_DATABASE_URI"] = "mysql+pymysql://root:@localhost/bharat"
# if (local_server):
#     app.config['SQLALCHEMY_DATABASE_URI'] = params['local_uri']
# else:
#     app.config['SQLALCHEMY_DATABASE_URI'] = params['prod_uri']

db = SQLAlchemy(app)

#sno,name,email,phone_no,mes,date

class Contacts(db.Model):
    sno = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(80),nullable=False)
    email = db.Column(db.String(30),nullable=False)
    phone_no = db.Column(db.String(12),nullable=False)
    msg = db.Column(db.String(120),nullable=False)
    date = db.Column(db.String(20),nullable=True)

class Post(db.Model):
    sno = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(80),nullable=False)
    slug = db.Column(db.String(30),nullable=False)
    content = db.Column(db.String(10000),nullable=False)
    date = db.Column(db.String(20),nullable=True)
    img_file = db.Column(db.String(20),nullable=True)
    sub_heading = db.Column(db.String(60),nullable=True)

@app.route("/",methods=['GET'])
def home():
    posts = Post.query.filter_by().all()
    #[0:params['no_of_post']]
    last = math.ceil(len(posts)/int(params['no_of_post']))
    page = flask.request.args.get('page')
    if not str(page).isnumeric():
        page = 1
    page = int(page)
    posts = posts[(page-1)*int(params['no_of_post']):(page-1)*int(params['no_of_post'])+int(params['no_of_post'])]
    if page == 1:
        prev = '#'
        nxt = '/?page='+str(page+1)
    elif page == last:
        prev = '/?page='+str(page-1)
        nxt = '#'
    else:
        prev = '/?page='+str(page-1) 
        nxt = '/?page='+str(page+1)
    
    return render_template('index.html',params=params,posts=posts,prev=prev,nxt=nxt)
	
@app.route('/about')
def about():
	return render_template('about.html',params=params)

@app.route('/dashboard',methods=['GET','POST'])
def dashboard():
    if 'user' in session and session['user'] == params['admin_user']:
        posts = Post.query.all()
        return render_template('dashboard.html',params=params,posts=posts)
        
    if flask.request.method == 'POST':
        username = flask.request.form.get('uname')
        password = flask.request.form.get('pass')
        if username == params['admin_user'] and password == params['admin_password']:
            session['user'] = username
            posts = Post.query.all()
            return render_template('dashboard.html',params=params,posts=posts)
    return render_template('login.html',params=params)
    
@app.route('/post/<string:post_slug>',methods = ['GET'])
def post_route(post_slug):
    post = Post.query.filter_by(slug=post_slug).first()
    return render_template('post.html',params=params,post=post)
	
@app.route('/contact',methods = ['GET','POST'])
def contact():
    if (flask.request.method == 'POST'):
        #add entry to database
        name = flask.request.form.get('name')
        email = flask.request.form.get('email')
        phone = flask.request.form.get('phone')
        message = flask.request.form.get('message')
        #sno,name,email,phone_no,mes,date
        entry = Contacts(name = name,phone_no = phone,msg = message,email = email)
        db.session.add(entry)
        db.session.commit()
        try:
            mail.send_message('New Message from '+ name,
                            sender=email,
                            recipients=[params['gmail-user']],
                            body=message + "\n\t\t\t-" + phone
                            )
        except AssertionError:
            return render_template('contact.html',params=params)     
    return render_template('contact.html',params=params)

@app.route('/edit/<string:sno>',methods=['GET','POST'])
def edit(sno):
    if 'user' in session and session['user'] == params['admin_user']:
        if flask.request.method == 'POST':
            box_title = flask.request.form.get('title')
            box_sub_heading = flask.request.form.get('sub_heading')
            box_content = flask.request.form.get('content')
            box_slug = flask.request.form.get('slug')
            box_img = flask.request.form.get('img_file')
            date = datetime.now()
        
            if sno == '0':
                post= Post(title=box_title,sub_heading=box_sub_heading,content=box_content,slug=box_slug,img_file=box_img,date=date)
                db.session.add(post)
                db.session.commit()
            else:
                post = Post.query.filter_by(sno=sno).first()
                post.title = box_title
                post.slug = box_slug
                post.content = box_content
                post.sub_heading = box_sub_heading
                post.img_file = box_img
                post.date = date
                db.session.commit()
                return redirect('/edit/'+sno)
        post = Post.query.filter_by(sno=sno).first()        
        return render_template('edit.html',params=params,post=post,sno=sno)
        
@app.route('/uploader',methods = ['GET','POST'])
def uploader():
    if 'user' in session and session['user'] == params['admin_user']:
        if flask.request.method == 'POST':
            f = flask.request.files['file1']
            f.save(os.path.join(app.config['UPLOAD_FOLDER'],secure_filename(f.filename)))
            return "Uploaded Successfully"

@app.route('/logout')
def logout():
    session.pop('user')
    return redirect('/dashboard')

@app.route('/delete/<string:sno>',methods=['GET','POST'])
def delete(sno):
    if 'user' in session and session['user'] == params['admin_user']:
        post = Post.query.filter_by(sno=sno).first()
        db.session.delete(post)
        db.session.commit()
    return redirect('/dashboard')

app.run(debug = True)