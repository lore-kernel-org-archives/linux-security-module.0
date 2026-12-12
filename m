Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086942;
	b=LNYY6VDmrjTrYu9K62pukYoe+NlP3K8YvrzzRCxGk2x7ateEeOX5qK6KElL+8cs30Acp
	 tzChDPHGSJusU4Bg+Q9sXo236SWzmAkAaev7Ib2YTQSRO2LfSjJDtw2abp5ZFu/vSYNYS
	 n0PWOFbGkApyNXFg2Lhx8bTQ1F/3wssCldbiZ5FLZGJUQWAaC0W5dnmJhQzllXOcC46sU
	 nSzoyKRsgMy23GcHRoGotqI+siz0ld05yGvTpv2FQUw+1sxsELNpc1/5tDAAhVVoLQuSp
	 D4+Ia5OTLxsZBtJfSCL7y/4UMyYK8QG39rKZ03P/cUAgCDw+J1QELbHXZVLo4YCuRDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZGgJ04z4a9HEuqnqy6/Yw+f7+rw/zJecUCqjL0lFFM0=;
	b=gYde/xoRt3fHbGjBpPlDEkLhXJvGiKfqMWoQiOR/RKR+wBHhXp25wGoG3hk3vh/kfD5/
	 xOG3onmPjij33Z1DtusLDLGEk4FtovQ1Q0YfJO4rlbK8617LTdeWB2ektaiJih2au/4wf
	 fYwYLgiSQ6XZb/h9M5cd34SyPWZS7gzrrVKvZBF1j1OisWZGA4OypeiLpwAgnZEQ6TFbm
	 arX9TznSp7RsAKX0c+PdWCu8D+eyDc+sVS+jZQ3JY0eCULD1Vbn4HmC3aMg3AVffXz+7z
	 xKKaKcgRcvO15b1zbn1JvSbtcVWN8R8yJ/z51ubquLZN87sdofm/4PqxkQeLDhgOyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfOXQ3CC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75ABF606A32E
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfOXQ3CC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BF21F01568;
	Sat, 12 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086942;
	bh=ZGgJ04z4a9HEuqnqy6/Yw+f7+rw/zJecUCqjL0lFFM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hfOXQ3CCmNZt0dv0835xt5ueyPES3Vi+EauDfK8tlazGdZ1ozG54HLKz/ugE35Stz
	 /O+7JMsUhF+mrk/EjSuKhImQ9WHwjjFv8A2LVgCGsPK9yUtp6WtFnBQWfBambLZRzm
	 lOU/mTYmliV1Adv6eWpnF5OJ8o9pb89lauq4Rf7gnSh5o4IG+kpB048tX8TgzJYRGk
	 dbRQa6jB84URP+8dOE416JJVRsoDZvgIPA72IhD5scm4/bGqTXgWTiSPJVP0BJ7Uro
	 vjX6IKgNwuN86v1bMgUAFDbI72FZGiVy8MlKQqQGNuldDEnv+nI5doCX+UpPxJ18sk
	 /P4wgM8n0Pw+w==
Message-ID: <sashiko-outbox-265665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 06/10] handshake: Add a kunit test for the
 completion gate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-6-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-6-849356f6c73c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:49:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] handshake: deferred fput() in handshake_try_complete_test1()
  risks module UAF
- [Low] handshake: early KUNIT_ASSERT aborts leak tags and strand req in
  new test
--

commit 9fac7bbd05c7775582286c097f0cd3e9f4def63b
Author: Chuck Lever <cel@kernel.org>

handshake: Add a kunit test for the completion gate

This commit exports handshake_try_complete() and
handshake_finish_complete() for KUnit and adds
handshake_try_complete_test1() to verify that the completion gate fires
hp_done once and exposes transferred session tags.

> diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-tes=
t.c
> index b4a56c4350bda..d0d42caa6f3d7 100644
> --- a/net/handshake/handshake-test.c
> +++ b/net/handshake/handshake-test.c
> @@ -465,6 +465,93 @@ static void handshake_req_cancel_test3(struct kunit =
*test)

[ ... ]

> +static void handshake_try_complete_test1(struct kunit *test)
> +{
> +	unsigned long fcount_before;
> +	struct handshake_req *req, *next;
> +	struct handshake_net *hn;
> +	struct socket *sock;
> +	struct file *filp;
> +	struct net *net;
> +	DEFINE_STRINGSET(tags);
> +	bool first, second;
> +	int err;
> +
> +	/* Arrange */
> +	handshake_try_complete_done_count =3D 0;
> +	handshake_try_complete_saw_tag =3D false;
> +
> +	KUNIT_ASSERT_TRUE(test, stringset_alloc(&tags, 1, GFP_KERNEL));
> +	KUNIT_ASSERT_TRUE(test, stringset_add_dup(&tags, "alpha", GFP_KERNEL));
> +
> +	req =3D handshake_req_alloc(&handshake_req_alloc_proto_count, GFP_KERNE=
L);
> +	KUNIT_ASSERT_NOT_NULL(test, req);
> +
> +	err =3D __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
> +			    &sock, 1);
> +	KUNIT_ASSERT_EQ(test, err, 0);
> +
> +	filp =3D sock_alloc_file(sock, O_NONBLOCK, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, filp);
> +	KUNIT_ASSERT_NOT_NULL(test, sock->sk);
> +	sock->file =3D filp;
> +
> +	fcount_before =3D file_count(filp);
> +	err =3D handshake_req_submit(sock, req, GFP_KERNEL);
> +	KUNIT_ASSERT_EQ(test, err, 0);
> +	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before + 1);
> +
> +	net =3D sock_net(sock->sk);
> +	hn =3D handshake_pernet(net);
> +	KUNIT_ASSERT_NOT_NULL(test, hn);
> +
> +	/* Pretend to accept this request */
> +	next =3D handshake_req_next(hn, HANDSHAKE_HANDLER_CLASS_TLSHD);
> +	KUNIT_ASSERT_PTR_EQ(test, req, next);

[Severity: Low]
Can early KUNIT_ASSERT_* aborts here leak tags and filp, or leave req
stranded in init_net?

KUNIT_ASSERT_* exits the test kthread immediately without running later
cleanup, and handshake_finish_complete() does not take ownership of tags
until the Act section.

If handshake_req_submit() fails, tags and filp are leaked.  If
handshake_req_next() returns another pending TLSHD request in init_net,
tags, filp, and that request's file reference are leaked, and req remains
on init_net's pending list and rhashtable.

Registering cleanup via kunit_add_action_or_reset() (or allocating tags
just before handshake_finish_complete()) would avoid leaking on setup
failures.

[ ... ]

> +	fput(filp);
> +}

[Severity: Medium]
Can this fput(filp) cause a use-after-free if handshake-test is unloaded
before delayed_fput_work runs?

KUnit runs tests in a PF_KTHREAD, so __fput_deferred() defers closing
filp to delayed_fput_work.  Because CONFIG_NET_HANDSHAKE_KUNIT_TEST is
tristate and req->hr_proto points to handshake_req_alloc_proto_count
without a module reference, unloading the module leaves it dangling:

kunit / rmmod                     delayed_fput_work
handshake_try_complete_test1()
  fput(filp)
    schedule_delayed_work(...)
rmmod handshake-test
                                  delayed_fput() -> ... ->
                                    handshake_sk_destruct()
                                      handshake_req_destroy(req)
                                        req->hr_proto->hp_destroy
                                          <-- use-after-free

Calling __fput_sync(filp) instead, as handshake_req_destroy_test1() does,
ensures socket and request teardown completes before the test returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D6
