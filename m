Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796567351;
	b=mCh05xYeIVN4Xntpo9sW1sWI5argfCteo8848xwjAl7ZKz3qfFGOYRAwz/Y4qdg7MytK
	 d0wxDao8g0dCWx5GEveexHqZLwHgV2Hgu525+w0ucIcGjet90kQgfiyeJ9JrAJjhqk9kn
	 56VBSsZmc5hWg+rIn3QGu+eWYLtIhtP3KDEMQBDMXZWQRMgKN9ftXSKytllhhXFgV6d0Y
	 aRUL1PdJBBVLOzQ/793hZFKVrf2koQALSxnxT5mM7ob+71kfsmUdOSZlBZdmpo1/W0LPq
	 Hw4Bpqdi9BNC5AuI65jEDd6nJKEbCTkPI+8dEQr83ynqh7CfFIUz7V81KKQBFHQVXtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
	b=xq1dCNSZcotOAzWlrqXL6Idp700OEsoE9PFGQ+p9/TODEjsv/Sw/QuMLewPW173whsgX
	 g5sTPJQJYLog0xOgzPIcE27UC8SaOQuyL25c39PXMtT9toYSBoSSR9AAiQ2bYPwamgUC+
	 /X0uMie6jYJ6FBbJxUSZpmJitIwcBtMH9LndFb8mdRazv8BelFB8DflVnfbqmscT6REE0
	 /Fv4U3TdmJ5JmiCzjpZX2VU5yGLOVauVpj+iJze40vX2Ecj+x6yJaP2F2USiEP+17DVan
	 pH+dF/PziBze+blHpJ19IRxX7HNT7EuRP67baXmFzQ7AsXzgTJYE8vYWfd+rUYiFUYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem;
	arc=fail smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D45A606A326
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 14:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D45A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05b465cd1so16864815ad.3
        for <linux-security-module@vger.kernel.org>; Sun, 06 Dec 2026 06:29:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567350; cv=none;
        d=google.com; s=arc-20260327;
        b=ayGHkZSyDFO/rk+fQY+kahsH+0AWBUzchRNittFhDyAXDLP++pO1S5uWLwjStlJ3Xj
         QNHX3JubxeOGLjq6p/8QKWaaM5DSPnAwj1Av8C7hasC3Gj7rdEGRZrNTNcasda/o2Ftu
         d/r9It/flYEDt8IntRkpWcbvZuRoSXLhuRTeRSrcJg6pKayHIcF19XOOpv9xBx1qnvrK
         z2YCC02x27rfpt6dSVIRhkMRZ12IrEdmsWx1jH52qWBAKqsk+dAriyy7TUArO5PTTRJG
         IsK+ioVmfyMrEQuvrnritTfGmMMpqTwwEQiYTNdCv+eMU9W4Y9GGhM4mXDxuUrOLnj9D
         XO5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        fh=d/0OsJZbIWTuVq+wPt5HxWD+t2SXgqnyRQl2LZyD2bQ=;
        b=o6UMdh0/z52gm49NdcgaX7cS8hyG91RY5KpGWq1s/GBE4SvkftVW2Y2uj7bYlUnxou
         XZBTu8whOiDBu/2vd1Nf8NUD8HBGVrB6gEU9XASWMZuxN/orlCRFgwTPkcVwWvOUzbRq
         DwGxFT0R3bRs2TIO2WzZ7vUqMkLH00A9qAIpHajczefoADIY36u1l4idrGiJyTUOuNnB
         0H/zFbwssZcPhmD3++RzkAkKzaZ1QB05pJws2EBDs2Hqk6DGmk4glz9+YLN+/BTuU8dn
         jymM1rZdRLJg3l2/Yjn9sieXZ0+Jiaxu5YY4GD+OnhUpdUnlz/nDWud46PhO1JJd3mdF
         mcWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796567350; x=1797172150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=BofJRfem2gw50pghIORXAANQoFyYcgnwUtROmV0IFF5dn673lN9MSne8dyGdhdXAUH
         r3RTYBHnC2N0nlq34XDklJhTCOY6ub3E0ft1QWwnDWal8mCTD4Qg9F1Uo2Z22mkhZNts
         KI3RuzwXSZYbkuMhTLWXufIIdznEm8xdxb1Yj04laYxQv+Ydpxc7j+BWNUzWH9JbCqKI
         3kWKo+KHmuDpKw9PCiInYWqX2YqjcDvGm7MuYaHZCrhWFm6Np/6aHQDWyOkrnQm9uKMX
         ZtWo+P5IwadxSb8jehLEkIthLqfOtI1gNxw0GGhTIhpb81xcH0F+2NFseqZmxOES3i5o
         7fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567350; x=1797172150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=zRxDF/BnYDV6LqYH+orIxevLV8QjAyT/deJjbD7/b+ExvZ//7ROg8joqJgZuGwGEz9
         h3BSWzG0jw8Mb+/FRE81n3Cn/Y2GnxtPB94aG4aaQm9xgxsSCGxvZAf4RE1k6gkxZ+3u
         ph0pLJPdzMvm1n/7S10swsk8O7Qd4FX3ujC1+C3sTesjv3WhKxrIYMSMDZ1vj6Vdrh1G
         qHvl9jtuL422oCT+k8KkWM8o6jcNkKT/+eK4GsSl2nVHq6MJmHMgoxTfwDwG3xpgO7Tb
         7zbXIuwa7lb/L5ncGGD7uMaKvcgtQIS1lrMtgZTZdoj3HfQ8/MwL6I62dy4xii45a3L7
         nfQA==
X-Forwarded-Encrypted: i=1; AL+hErEYxWySKV0n4zLNiP4IN+K4bYcvD702ukw5aVSY/kImzRg8HGY5+16Pxle8KbUX8e49ZJg3jHF+5+g5RBJjYOnp4wigCyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVi8uHMOnUnb7bqKA8UdAZEglNbuTyqhRm0TBsXeBF0//C70uW
	MQR1Ki628HlqgdBCMMd6EdsaShr6ZeWiHZMAyiKVK7EK++CG4Q9gHcGDxHRC51bxiuqdcooUIP8
	ggA+vSRAPJVurjMEErhRiwzel5BQHU3425RdzW+z8
X-Gm-Gg: AZFdTZe1zcuZosplCFoYFXs0fP5Hkq+2JckXv38E4lM1NnWcP6MER9ztV1KPHv0jREe
	1MBtt56eJ5zKeqGOLRoLh1LJfzRlWNbLiQQshCOnm08Dos2vcXD7A+IKzZLDIeLRzlb1xKSgdyx
	0AE2B4dJ5PoyXHX0vOOLX7MYkzxovWjNYiXSajBkQHlP5dUVB0iG0qDq8O3RsV0r3N0KveJMcfy
	kzLhm6Pbjfp07+nKb70Xy1gTXKeAwlAYcQSOW+37tcPIcSyqqe/j0jPKrDEVqwEY/jmYRHOiOFQ
	OTGDk4uRHQ5lmgS9DjPdxDitDvHzurq1gsl9MReiT+6xt00E8V18I092TQVnZ2w5xb+Z/+/heno
	WN5A4zHTJd+Dpd8qolmnppC9VZxSXNsZltbdY0tti63kN1ZiOla/CtcH3qC/LExo/T4r/lg==
X-Received: by 2002:a17:902:ce10:b0:2df:9556:6848 with SMTP id
 d9443c01a7336-2f1ba008766mr68037535ad.4.1796567349843; Sun, 06 Dec 2026
 06:29:09 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com> <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
In-Reply-To: <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 6 Dec 2026 09:28:57 -0500
X-Gm-Features: Aa3M54qeG4eAikzVRsXHz-1MfHY0BtZPOHIZ91KlLXtOkBgiy2JtONfcz35I5f0
Message-ID: <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	luca.boccassi@gmail.com, andrii@kernel.org, bpf@vger.kernel.org, 
	casey@schaufler-ca.com, daniel@iogearbox.net, eddyz87@gmail.com, 
	gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> =
wrote:
> > > What has been changed then ?  Any context ?
>
> What I objected to last year was that
>
> a) only having lsm support wasn't good enough. We also needed to be able
>    to turn this off completely without it.
> b) fds cannot magically disappear or the fd list cut short as this
>    messes up the order. With -EBADF in the slot, an opt-in and a flag
>    the order is fine and it's transparent.
>
> > bpf lsm can do a part of this filtering already:
> >
> >   hook                 runs in  socket types      limit
> >   -------------------  -------  ----------------  ---------------------=
---
> >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the sk=
b
> >   file_receive         recvmsg  all               final fput() in recei=
ver
> >
> > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > unix_stream_sendmsg() has no such hook.
>
> We woulde us it in at a bunch of cases. Two immediate ones that we
> already tried writing:
>
> (1) System services that have to accept fds from unprivileged peers
>     but must never end up holding certain types of files. FUSE files are
>     an obvious example but there's an a lot more.
>
>     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
>     Filtering in recvmsg() doesn't help either because by then the
>     receiver may hold the last reference and has to put it.
>
> (2) Request filtering. A service is sent sockets or pidfds with xattrs
>     set on them and wants to reject the ones for requests it doesn't
>     want to handle based on those xattrs (they can be read locklessly).
>
> sk_filter() is a good place:
>
> * we're in the sender's context
> * we know the receiver
> * the files haven't been queued yet
>
> The crucial part for is that a file we reject is dropped right there and
> never makes it to the receiver otherwise the receiver will be
> responsible for cleaning it up which can be abused for a targeted DOS.
>
> So file_receive() doesn't work for this. socket_sock_rcv_skb throws out
> the whole skb so it doesn't work either. We need to be able to filter
> for fds we expect and want.
>
> The receive side has most of the pieces already since we did a lot of
> work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that an
> LSM denies in recvmsg() keeps its slot and gets the errno instead of
> truncating the array naturally preserving the order and thus allowing
> very targeted drops while leaving the array itself alone.
>
> So what we need is:
>
> * a per-file verdict in sendmsg() for all socket types, after
>   unix_scm_to_skb() and before scm_stat_add():
>   - unix_dgram_sendmsg() next to sk_filter()
>   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fds
>
> * the file needs to be dropped right in sendmsg(). It can never show up
>   in the receive queue, the inflight accounting of the gc graph
>
> * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
>   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC as
>   that will result in an abort in userspace.
>
> * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them a
>   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
>
> Given that last time there was opposition to the idea of letting lsms
> modify data there's no need to pursue an lsm implementation.

While removing a portion of the data passed, e.g. dropping a passed
file descriptor, isn't something we want to support in the LSM layer,
but reassigning a file descriptor to a null/dummy/EBADF/etc. file
based on a security configuration is reasonable for a LSM and
something at least two of the LSMs do today; albeit not quite as
needed/described above, but I see no reason why that couldn't be
added.

--=20
paul-moore.com
