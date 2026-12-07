Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677144;
	b=Omy2QBXl2KdNHiFZFCmHquXut7zYcYbRlvriWqXoR8Z3MF0sEBs5FJsNKqUV+5D4ybLl
	 /3gvrb6AVofxsQybyT+3ofilAj4lhqg+1nYBsB8N9ctiIcuAwr3t9ikUysImiPePt7w9U
	 +XHvNqdS8UKZTD4meUQWmguBfTEQnJRHIBpXXLKg6MwgVMCQkUyPUs6iG62UljvuPAStd
	 5aIFbO5/pUjEA2sn7rqMcKlPe194fJilAhfs+8A6iyYoDCrounJv3bqg5jatAZi9xFGM/
	 mrLDZOJtqgSpVmbEEZ4RpkUhIq7v6iBpvbPe5uVvcM0evWopoo3oQSzbc3qT+LGWErA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
	b=Id1p+2UwoZ6o+EAS+Zhggtl/IiZPbcHMtFqakwqp33WxNsr6bg4y8zaGsHMiKgVlPhgq
	 4KkShpvTUASLmEuRvhmswJg3GDrBCjLbdzWouRN62ukeC563LYl6eajg2nwsSd5WZBX9L
	 b91gGrKJFaAnp/wmkJJvV+0yZ4LrQY4iJ5cxmhI7dJTBfcAt5J8lM8dOcLO0QQk9NZwy/
	 ifTjIouKnZd3MnzSH6mHAv9p2kud7C18Fon0HXKRkf0d0MzwqoyAeXeeJkDETksZ1UzAl
	 dw4tFt9hkaVAeNQOjIECbTtsW9ljSvkHJX5WYWcnkSP7xO8i7Z5RgTFyCZ18gBZ44Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="C/eKaKF0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA2606A333
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 20:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAA2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C/eKaKF0
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so143731b3a.0
        for <linux-security-module@vger.kernel.org>; Mon, 07 Dec 2026 12:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677143; cv=none;
        d=google.com; s=arc-20260327;
        b=lOsnZ29W+1qxdarVPwbRLOe1fNEYMk1F/5XYy0fv7c6qMduOCFQcBelU8UhCx1YcUi
         9QII0gLOZwPH67Z1+Fa5lK9mLoRnBULbYV8ThEsqI8/N0huhSDEczNTKGI7Rl4rAE8Ei
         c08O3rXa0Ql5qrFrjRfSKmA/wez9Z5Eno2b7FV6w5cB/H3lSuQmrP113zmO95TxCwbFS
         jhJVGusctaoo/J+1ZQ8De/tb5yFpgXeAJEQAT/on6YQPP8kNGNriz8D1W4f6E0M/kT3x
         zJGLtLrg5tfOqSK0+t0uFs24Ur+d1zK2Wn8jJ+iLe43eg7Nz6/y/tZwCGgTsf+Mys3mh
         Sd/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        fh=G8cyXpbhp0/t6B+vGFARygnOeZGx2bcS6Gz28g93EsU=;
        b=nBLQYVp59LgfuQQ+5UudrVodkPykBT+s/dSrKfvJh8hz9KhFGCOJZj7j2SyvbBKrzn
         mnmHF1isQVJ57RnurBKYfxjJd/ZCSF1pKv6A4xUDMe9gBlVcrulygBlSNoNx07WSX9nq
         mBSDxW7dj0Bckn/Mg3yONR9snCD3JfnVdeWWzf3UJTJrr0rxdf6PUQLAOBgGLIY25LpX
         lRl6ZIIioxg+PlJi9uvtucFZQJXyEd/fY8X+vhhpR/AfqwErbE0a8c8a77t2mWJYaMhg
         Z5BCS244G22betu7MiqD9s7m/icjOM3RKkATUsbfxA3k8f2JmoOTBEQjSRWMupO/qD/x
         jdDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796677143; x=1797281943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        b=C/eKaKF009PYfWgucZM/ZwTZniF5/3UDTCG7jgaKug49ODZQSdFfrfwFjFM+8y0NbB
         XAgQEi6YRMEecQFpMxsuNv1uNAD27WuGboy+fLyhnaxC6CTSt8d3GcVflzdaCF4tcGj0
         TGlmg0U6CSdIgMuoSm0RQiyu2PrNoT6M9C4bJD57zUC7pWuVjKNkKHU2pW5rVUHPjnqD
         Lr8vmDLIPzQvW8zKx4c+VCDPPUXoIwhn0QlnaEWygt/FIquNVpSgYhGXZuvNGEqdUqE2
         vPEE2yWBcl+BjcwZ4zsduQltIz1cII4RFkIQv37Z4V6jlaXnoDu8OOpjYi/+8/b08xFA
         gkkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677143; x=1797281943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        b=H8AjgmRMbQKBDMQQBlBy3PujFLt7XHOcbGgJrljqLI2x8FR3w3rcPQVRxs+ucPuUmU
         D+HIowLJvvnV3UNG+ph6uRpUDDkGAbaI5GJoj4FDCzA3IaHTF0wk327uk9OY8pzcnK+I
         igSWcWcjtcU7Moqb0hjPK5OmwzWGlrjcm4KSPmqXr+UwFwGTc3UICHkgl5KZpzaZ3sFc
         5EmDDU6pN90lJgsGNjvd83FtHykMlXyspgjzJk/buzDoM3IduLUuEC6Ro5rjYTkTxw5h
         q0F+hqvFqwBOtzH7FUYE/sS8netQwThhCcpiVYi7kVACPj6eiKPPGpouD01t0AY831zZ
         00zA==
X-Forwarded-Encrypted: i=1; AL+hErGQzw5P6nL3Z6tP5LhiY/qlMImfKd3Rc8AmsgoTcaleboXKwP0iTFK71Zr81s0/zrS4zxkqz/nUGEK64c7xfnIM7TRN5dE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzKIPVBr/ijBEesSkxdY9leHqy+6lRIE1KdqV9K3GQu4qHXVQg
	gqw1NDDOFENr6t5S/vGua8JmtPb3QYNILKF7wHKpo4qjrH1kWnNSNgvefJG/SovrHB9qbsVK4zy
	fbzaz0mHhOdXWROJ56htsZFPuqGoj+uhtNyPR3yz6
X-Gm-Gg: AZFdTZd7p0UKP7EMoFxeXxnaZpQn5WGJOLco3Wqn3jrgjn9uEckqTM3hhWyewQ/i7cX
	S5k3I7zRi7+TR5JEPFXkNiTGi2QWwpaOrHBYYo+GT81GV6Tokk+D2VkwTEun3oefCJ9qmZdphfV
	bKOyBs2lLPzcDsIy31jGW+JUfgWi9+uosbDsggFj3BVIeEXkdphIdJs7yaafHRM2uxq+4yImNCh
	HtqEsavS7pttEKSowJ3Int58WpaA5ilOuYOMg6WMgEypOv6JN+w96nrSe3K7UJPV/+jziR8DgGG
	fqhubzo6gpuZnzCCZlgX2p6JrSPNNDaatbG4d+MjygZp96isWe3P5xnd5CrIQ1GzbB7AyiRm/wR
	szLfl55gVJvT5bapBtlM4BUJXW2L3dfe3fgA0RcGjrvorPlcWiCuRuJdXTIVUTZth+rWB
X-Received: by 2002:a05:6a00:4c13:b0:8c6:37f1:16cb with SMTP id
 d2e1a72fcca58-8e3a07cef35mr411739b3a.47.1796677143116; Mon, 07 Dec 2026
 12:59:03 -0800 (PST)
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
 <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com> <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
In-Reply-To: <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 7 Dec 2026 15:58:51 -0500
X-Gm-Features: Aa3M54pV3H5V0NEvtzLfwkWlIWSsr14EgGz2wLOxpw6LEHhmQDN6b_XEeNHOFQ8
Message-ID: <CAHC9VhTQmHQ7jaEKzaUG5fAeQNQZaqsxjt=A7OcVUXNqw7enKg@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 8:21=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sun, Dec 06, 2026 at 09:28:57AM -0500, Paul Moore wrote:
> > On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kerne=
l.org> wrote:
> > > On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > > > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> > > > > What has been changed then ?  Any context ?
> > >
> > > What I objected to last year was that
> > >
> > > a) only having lsm support wasn't good enough. We also needed to be a=
ble
> > >    to turn this off completely without it.
> > > b) fds cannot magically disappear or the fd list cut short as this
> > >    messes up the order. With -EBADF in the slot, an opt-in and a flag
> > >    the order is fine and it's transparent.
> > >
> > > > bpf lsm can do a part of this filtering already:
> > > >
> > > >   hook                 runs in  socket types      limit
> > > >   -------------------  -------  ----------------  -----------------=
-------
> > > >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of th=
e skb
> > > >   file_receive         recvmsg  all               final fput() in r=
eceiver
> > > >
> > > > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > > > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > > > unix_stream_sendmsg() has no such hook.
> > >
> > > We woulde us it in at a bunch of cases. Two immediate ones that we
> > > already tried writing:
> > >
> > > (1) System services that have to accept fds from unprivileged peers
> > >     but must never end up holding certain types of files. FUSE files =
are
> > >     an obvious example but there's an a lot more.
> > >
> > >     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
> > >     Filtering in recvmsg() doesn't help either because by then the
> > >     receiver may hold the last reference and has to put it.
> > >
> > > (2) Request filtering. A service is sent sockets or pidfds with xattr=
s
> > >     set on them and wants to reject the ones for requests it doesn't
> > >     want to handle based on those xattrs (they can be read locklessly=
).
> > >
> > > sk_filter() is a good place:
> > >
> > > * we're in the sender's context
> > > * we know the receiver
> > > * the files haven't been queued yet
> > >
> > > The crucial part for is that a file we reject is dropped right there =
and
> > > never makes it to the receiver otherwise the receiver will be
> > > responsible for cleaning it up which can be abused for a targeted DOS=
.
> > >
> > > So file_receive() doesn't work for this. socket_sock_rcv_skb throws o=
ut
> > > the whole skb so it doesn't work either. We need to be able to filter
> > > for fds we expect and want.
> > >
> > > The receive side has most of the pieces already since we did a lot of
> > > work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that a=
n
> > > LSM denies in recvmsg() keeps its slot and gets the errno instead of
> > > truncating the array naturally preserving the order and thus allowing
> > > very targeted drops while leaving the array itself alone.
> > >
> > > So what we need is:
> > >
> > > * a per-file verdict in sendmsg() for all socket types, after
> > >   unix_scm_to_skb() and before scm_stat_add():
> > >   - unix_dgram_sendmsg() next to sk_filter()
> > >   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fd=
s
> > >
> > > * the file needs to be dropped right in sendmsg(). It can never show =
up
> > >   in the receive queue, the inflight accounting of the gc graph
> > >
> > > * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
> > >   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC=
 as
> > >   that will result in an abort in userspace.
> > >
> > > * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them=
 a
> > >   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
> > >
> > > Given that last time there was opposition to the idea of letting lsms
> > > modify data there's no need to pursue an lsm implementation.
> >
> > While removing a portion of the data passed, e.g. dropping a passed
> > file descriptor, isn't something we want to support in the LSM layer,
> > but reassigning a file descriptor to a null/dummy/EBADF/etc. file
> > based on a security configuration is reasonable for a LSM and
> > something at least two of the LSMs do today; albeit not quite as
> > needed/described above, but I see no reason why that couldn't be
> > added.
>
> Silently dup()ing the file descriptor to /dev/null like selinux does
> during exec is not enough and it's also a cause for subtle data bugs.
> The reason selinux can't do this during exec is that it is not ok to
> just silently lose a file descriptor so dup()-ing to /dev/null is the
> best shot.
>
> For SCM_RIGHTS it is the correct behavior though because the caller can
> learn at _receive time_ what fds were dropped. It must inspect the
> array. After exec you cannot require a task to re-evaluate it's
> non-cloexec file descriptors.
>
> So for SCM_RIGHTS dup()-ing the fd to something else is worse because
> instead of the other side immediately realizing that a file descriptor
> didn't get sent it will end up using a file descriptor that is a sink
> potentially dumping a bunch of important data into /dev/null without
> ever realizing that.
>
> So we want to keep the array in tact, inform the other side that fds
> were dropped and raising -EBADF in the position in the array. If that's
> acceptable that's great, if not then that's also ok and then we can
> proceed with a bpf only solution.

I only mentioned the existing AppArmor and SELinux fd dup'ing to show
that there is precedent for the LSM manipulating the file descriptors.
As I mentioned, the existing manipulation isn't quite the same as what
you are describing here, but I still believe there is broad precedent,
and I don't have a problem supporting that in the LSM.

As far as the SCM_RIGHTS fd passing access control is concerned, from
a LSM perspective it would be preferable if the -EBADF fd substitution
was done in the socket/SCM code based on a decision made in the LSM
hook as opposed to the individual LSM hook callbacks being responsible
for the substitution.  Not only does this ensure a consistent behavior
for blocking the passing of SCM_RIGHTS fds, it also opens the door to
granting visibility of the SCM_RIGHTS fds to all the enabled LSMs who
want it (of course this would require the hook to behave slightly
differently than the typical fail-fast behavior seen in most hooks).

However, if there is no general agreement on how to handle the
rejection of a SCM_RIGHTS fd, e.g. -EBADF, then we would have to move
that code into the LSMs.  I tend to believe that would not be the best
approach, but in this particular case it isn't something I feel strong
enough about to raise an objection.

--=20
paul-moore.com
