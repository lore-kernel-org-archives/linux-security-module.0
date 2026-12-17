Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481125;
	b=Mz40mCUYFKM8uYoEmJeVUfvP5iolmmtDe4ZquovHTeB4zJN+gNIqRVyOZNeDx/MVY1RX
	 RxPCMD1umEL7/sCvnSS9UAYZVauL28cVccG87g6r8dXxQn+VPvgoN5QBkZGEM4eizkYmF
	 Co6hrUGJaxvjeiS9iSTx4ul6whHw6ZOQ8zdwXjUK/Q4tgRAmAp/KDRHiWvUqTmIBxXbkO
	 kBEPIvmhefdwNxgkqkPv/upS/KqzYceXguKr/dzZKIc1G7RDPtxkBHS9jRIOrwWy3/SAs
	 0q4iohiM752pRkjaAopDeyuulxpdTHinClvJd7lO8qsziV0FneF3wmNzDYZ9LFwQKoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
	b=uBHtNQKuj0HOzo3PYWYrcumDetCkIYpe78y6ucan1Kfd6PliOmgS1LFSOxAtVpg9e3GD
	 PLu4JPa7Ur1AygUaS5cqw4sJlXtB2/aS8QGHmvWDR8spkBB6/1dXUUftS3wzbZbvTAqI/
	 3EP5IOrU7FyOwvv6RKGfehLriK7mVCetFdQmwIVA/N9ePWTBXE8VDiH1F1xC3dHnQXlK8
	 5jctRqQ8hQKrcAwabTKDGjaZyzRiJfjbIh66oc4bjulYSTWuYexvIlDbNiNSM2VyMaeV3
	 +aeByh/zQ+6ZYUUa1bEyoLRrja7N3hS0nMX+4IWCLMvRPRlgJzmN22WaTWfWNTJ26hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n6Eo/d/4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01EA606A320
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 04:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n6Eo/d/4
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5cd9b3131so384494c88.1
        for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:18:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797481124; cv=none;
        d=google.com; s=arc-20260327;
        b=oSLR4yt5w1vv841wT0X0HNjPP9k/aOtMsqqSwdjQDq+Gdk+/uuC8RBd1GU/b9Bqko9
         ybRDrcwwJZHObIYxHi8CHMyTS9TiCLBl2sg9p0xnqEKKr2hvtYK+jcXdOsqCo1qhyZay
         mgtoKTj4XnBAGhS0rtx++Gqrht7FP4R1/kkRGJSMFhvc6kG8QFhp1dcvYINuLbKL8brr
         CcdRZ15sIi4wpZr5fDln+IJUqnlhteRRIKBfJ+kPHhQXV51PshNtkjXr0RogRrB2feVz
         EgR0PIwcTbNcH1NuhuwtIaTanjTHN9nYskO4AoHhKZwjHf7eGxuSCFpKmxBpCRGeKOS7
         ongQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
        fh=gEMfvK7hIyDkFqP4QtbjD96yUGGcRF3rRCBzAJ8eY6w=;
        b=mu57f/AfUHYrHTAWKSnzfu6mWl32muRkPMZoyUvuTEAuWKEwL4K4hp8F8Ho4PX/1ZY
         I6XoQoCZg58l9ti9C02eu3PiK5xCSnyttA71j3uww45Tyo3/9w6YGIm7wNofZEQiVevJ
         ILu7tc32+2AAM1zqmRgLcH9N/aEE3HGG0/aH4I61t8QPa5MsAOlF55u07sK8MmcbshU6
         ulHZ/SV0xa58weDe67LQTmKdxRjzAgwme4keEcj+JrYReXV5B1U0O7nZ4thxEYe4MJdB
         O84yQ1dupjF/GpAVlc8yfJ4Yo/5szlSebKC0UGwg3MLH1pB+TCet1AnMgsm2QWEBngWj
         Dx/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797481124; x=1798085924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
        b=n6Eo/d/4UlZuGTvPYI+L9SCqd1YDSxoPXVJbeDSyOHpNzVRg+8UTwC66RyPjUHZmX+
         g8qW8J04fZTd7+HnygeMMDOiwbrx4cU9hvfvq38BQGAHi0BMxwSvOa+nUhMqoJOdsgXJ
         uCfJTAndcuTmSYUDISKCZkUIF22YiqLwxqbHt8+C5mApx8L1KTqE3R/Jrl/dmiGsKmEy
         /wR4F8n6gJbBQt4sqV5k8dso1v0VEr5k3ndbBrKCQT8vNe8gJjuLjMQs07Yd1ne+AFeW
         c0nzDlXu7xVGbLO0InBdPdzTzQNlom9t982T/0v/lR7LzbbVmNUMuvnhDDxUiaOIAXWn
         6piw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481124; x=1798085924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Azg0CdfUWg6iZFtniSgmvzYIvrInrWqHYBkX8R1NE4g=;
        b=hhgUUhi7bGRO30Lx8crtLNWTZcPd1cejefbviCr5DEe3+CV/2z+zqVavPj2Uai9Hw8
         QECt9r/UFGyzE3xPGPr1rQ3IUIWH6BzhVZlw+ToaoP3aakPJ0o8PmHXb+eKT4Og4CkFZ
         qeYAGFZ9oEbkpv2FxSWloT2BbwWNVzdMB9lYcYiLbPReZhGfVZBXT4TVCJ/flLKm84wk
         kZ3YY1sqkTtuymQlU5EvmXqTP21Cra6yINosgNU0iW0Z4O6n5J+N/Mmm80+dYO1nREQz
         7t1Te0Uv9/edmdhAHlj4B3sWC1NPFmgSNiBctDOGPybFhYPyF++gZ0MNrvCiATfVZ1mY
         bU6Q==
X-Forwarded-Encrypted: i=1; AL+hErGxk/d/uMD7yROYZw4VD8dECTcvexxBxIMJTs0l01y2hBxLr3XByL6+kiqsps4asUSmFg6Aou8bIK6DbVgrZ0Pt5B5M7PE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+tgWIEeZCqhzjnQCjYqAvVQ+u/ljpsZsfBZK0fMowQHKBUBZM
	NeF1V5EMGc/+dgZw0q8YHWV9aRnOBiIYhVRGT27zn/E+QXdAcjS4g3seCJTWuqV/FhNBla1l9BX
	77J0cx0QxruqgRHlbtl5Ym0iiJU3c/CvDoYJCsHQY
X-Gm-Gg: AZFdTZeuHxN+00U+2wz7UXBkcMmZzWQ0uYz7LwFQRFSlpv2TqjxZy4dzo0zInRqdWoV
	oeAgC0ArQghX9C7TCGGH0fHvmZcs2s9W8Z5l3dL+sJDmFDN0e+DHuM5AtWT/fL05WMsI9Tp0COb
	9CAKvi2HLwvjEip17gfF1FqhDmiX+Pje9uvmmDlblWq06fNedjXROMVv8ZFC0bNu6Otl2JDbyUd
	tpepQqR48Cy+WZaVar8ZCeOQecTbIdoi9oY1xJe/aYb+bhYttE3U0CWnwLELiM5pDeh0hHjnpYy
	BHPpSvInB6MHFtG+SKs+tb7/XvgPbdxUqx+MbpXUHYv02QoCwUGbUknSJ8ubTPU5C+TDZ0QGTP7
	QVh5P6O6uI8tLSw+6+XRka4iBDKNrHJLZzmVW6W5sfrmr7GSZE6q4eN8pxEUF21Ha6SvAlehaoA
	RNeQ4d8cosI24MsD7b1ZX1OZbw7qbw0fKvR0idU+K11qAq564jzbt5h02TcRPwI5GDy7sD2A==
X-Received: by 2002:a05:7023:d218:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1bc09e490b1mr486403c88.10.1797481123248; Wed, 16 Dec 2026
 20:18:43 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116021845.2533130-1-kuniyu@google.com> <20261116021845.2533130-2-kuniyu@google.com>
 <20261207.eZafai1quo7i@digikod.net> <20261216.uoTo9iaTh6la@digikod.net>
In-Reply-To: <20261216.uoTo9iaTh6la@digikod.net>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Wed, 16 Dec 2026 20:18:30 -0800
X-Gm-Features: Aa3M54ovlfamQ8TW0YRTy7Iuu-6MJD8NTLgd3-3Yircm8jln5EwlEEZLYiVQ5ms
Message-ID: <CAAVpQUCow1cmfXe2QmKQm1HOcdJhgpwej+BFQ6TAxjBapFooOg@mail.gmail.com>
Subject: Re: [PATCH v1 net-next 1/4] selftests: landlock: Replace MSG_OOB with O_ASYNC+F_SETSIG.
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Jakub Kicinski <kuba@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:30=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@digi=
kod.net> wrote:
>
> This patch is still in linux-next and it's conflicting with another one.
> Could you please fix this patch (see my review), either directly in the
> commit or with a new version?

Sorry I missed the previous email.

The patch is in net-next.git and the commit is immutable, so
I think it has to be resolved when merging -next trees in the
upcoming merge window.

https://lore.kernel.org/netdev/axbkdiViBS-9B7YH@sirena.org.uk/


>
> Regards,
>  Micka=C3=ABl
>
> On Mon, Dec 07, 2026 at 10:14:15PM +0100, Micka=C3=ABl Sala=C3=BCn wrote:
> > On Mon, Nov 16, 2026 at 02:18:18AM +0000, Kuniyuki Iwashima wrote:
> > > AF_UNIX will drop MSG_OOB support.
> > >
> > > scoped_signal_test.c uses MSG_OOB in fown.sigurg_socket and
> > > trace_fown.deny_scope_fown to trigger SIGURG and exercise
> > > security_file_send_sigiotask().
> > >
> > > The same hook can be exercised via send_sigio() with a plain send()
> > > by setting O_ASYNC and F_SETSIG with SIGURG on recv_socket.
> > >
> > > Let's replace MSG_OOB with O_ASYNC and F_SETSIG so that the tests
> > > do not depend on CONFIG_AF_UNIX_OOB.
> > >
> > > Note that with O_ASYNC set on recv_socket, closing client_socket
> > > while recv_socket is still open also triggers SIGURG for POLL_HUP
> > > in unix_release_sock(), which would emit an extra
> > > landlock_deny_scope_signal trace event in
> > > trace_fown.deny_scope_fown.  Thus, the child waits for the parent
> > > to close recv_socket via pipe_parent before closing client_socket.
> > >
> > > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> >
> > Looks good to me but please use the "selftests/landlock:" subject
> > prefix.
> >
> > > ---
> > > Cc: "Micka=C3=ABl Sala=C3=BCn" <mic@digikod.net>
> > > Cc: "G=C3=BCnther Noack" <gnoack@google.com>
> > > Cc: linux-security-module@vger.kernel.org
> > > ---
> > >  tools/testing/selftests/landlock/config       |  1 -
> > >  .../selftests/landlock/scoped_signal_test.c   | 55 ++++++++---------=
--
> > >  2 files changed, 22 insertions(+), 34 deletions(-)
> > >
> > > diff --git a/tools/testing/selftests/landlock/config b/tools/testing/=
selftests/landlock/config
> > > index 5568d7a4b2d7..fb617c1a4ce3 100644
> > > --- a/tools/testing/selftests/landlock/config
> > > +++ b/tools/testing/selftests/landlock/config
> > > @@ -1,4 +1,3 @@
> > > -CONFIG_AF_UNIX_OOB=3Dy
> > >  CONFIG_AUDIT=3Dy
> > >  CONFIG_CGROUPS=3Dy
> > >  CONFIG_CGROUP_SCHED=3Dy
> > > diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/=
tools/testing/selftests/landlock/scoped_signal_test.c
> > > index 259cdcc8aa5c..c4c365007370 100644
> > > --- a/tools/testing/selftests/landlock/scoped_signal_test.c
> > > +++ b/tools/testing/selftests/landlock/scoped_signal_test.c
> > > @@ -405,24 +405,6 @@ static int setup_signal_handler(int signal)
> > >     return sigaction(SIGURG, &sa, NULL);
> > >  }
> > >
> > > -/*
> > > - * MSG_OOB might be disabled in the kernel via the CONFIG_AF_UNIX_OO=
B
> > > - * switch, so this function can be used for probing for its availabi=
lity.
> > > - */
> > > -static bool has_af_unix_oob(void)
> > > -{
> > > -   bool available =3D false;
> > > -   int sp[2];
> > > -
> > > -   if (socketpair(AF_UNIX, SOCK_STREAM, 0, sp) =3D=3D 0) {
> > > -           available =3D (send(sp[0], ".", 1, MSG_OOB) =3D=3D 1);
> > > -           close(sp[0]);
> > > -           close(sp[1]);
> > > -   }
> > > -
> > > -   return available;
> > > -}
> > > -
> > >  /* clang-format off */
> > >  FIXTURE(fown) {};
> > >  /* clang-format on */
> > > @@ -473,8 +455,8 @@ FIXTURE_TEARDOWN(fown)
> > >  }
> > >
> > >  /*
> > > - * Sending an out of bound message will trigger the SIGURG signal
> > > - * through file_send_sigiotask.
> > > + * Sending a message to a socket with O_ASYNC will trigger
> > > + * the SIGURG signal through file_send_sigiotask.
> > >   */
> > >  TEST_F(fown, sigurg_socket)
> > >  {
> > > @@ -485,9 +467,6 @@ TEST_F(fown, sigurg_socket)
> > >     int pipe_parent[2], pipe_child[2];
> > >     pid_t child;
> > >
> > > -   if (!has_af_unix_oob())
> > > -           SKIP(return, "CONFIG_AF_UNIX_OOB / MSG_OOB not available"=
);
> > > -
> > >     memset(&server_address, 0, sizeof(server_address));
> > >     set_unix_address(&server_address, 0);
> > >
> > > @@ -521,14 +500,14 @@ TEST_F(fown, sigurg_socket)
> > >              */
> > >             ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > >             /* May signal itself. */
> > > -           ASSERT_EQ(1, send(client_socket, ".", 1, MSG_OOB));
> > > -           EXPECT_EQ(0, close(client_socket));
> > > +           ASSERT_EQ(1, send(client_socket, ".", 1, 0));
> > >             ASSERT_EQ(1, write(pipe_child[1], ".", 1));
> > >             EXPECT_EQ(0, close(pipe_child[1]));
> > >
> > >             /* Waits for the message to be received. */
> > >             ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > >             EXPECT_EQ(0, close(pipe_parent[0]));
> > > +           EXPECT_EQ(0, close(client_socket));
> > >
> > >             if (variant->sandbox_setown =3D=3D SANDBOX_BEFORE_SETOWN)=
 {
> > >                     ASSERT_EQ(0, signal_received);
> > > @@ -560,20 +539,22 @@ TEST_F(fown, sigurg_socket)
> > >             create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> > >
> > >     /*
> > > -    * Sets the child to receive SIGURG for MSG_OOB.  This uncommon u=
se is
> > > +    * Sets the child to receive SIGURG.  This uncommon use is
> > >      * a valid attack scenario which also simplifies this test.
> > >      */
> > >     ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
> > >
> > >     if (variant->sandbox_setown =3D=3D SANDBOX_AFTER_SETOWN)
> > >             create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> > >
> > >     ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > >
> > > -   /* Waits for the child to send MSG_OOB. */
> > > +   /* Waits for the child to send data. */
> > >     ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
> > >     EXPECT_EQ(0, close(pipe_child[0]));
> > > -   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
> > > +   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
> > >     EXPECT_EQ(0, close(recv_socket));
> > >     EXPECT_EQ(0, close(server_socket));
> > >     ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > > @@ -1085,11 +1066,15 @@ TEST_F(trace_fown, deny_scope_fown)
> > >              */
> > >             ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > >             /* Triggers the asynchronous SIGURG to this file owner. *=
/
> > > -           ASSERT_EQ(1, send(client_socket, ".", 1, MSG_OOB));
> > > -           EXPECT_EQ(0, close(client_socket));
> > > +           ASSERT_EQ(1, send(client_socket, ".", 1, 0));
> > >             ASSERT_EQ(1, write(pipe_child[1], ".", 1));
> > >             EXPECT_EQ(0, close(pipe_child[1]));
> > >
> > > +           /* Waits for the message to be received. */
> > > +           ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > > +           EXPECT_EQ(0, close(pipe_parent[0]));
> > > +           EXPECT_EQ(0, close(client_socket));
> > > +
> > >             _exit(0);
> >
> > Could you use _exit(_metadata->exit_code) here, as in G=C3=BCnther's
> > child-exit cleanup? See
> > https://patch.msgid.link/20261104-selftests-refactor-v2-2-c52f23f7ce33@=
gmail.com
> >
> > >             return;
> > >     }
> > > @@ -1114,19 +1099,23 @@ TEST_F(trace_fown, deny_scope_fown)
> > >             create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> > >
> > >     /*
> > > -    * Sets the child to receive SIGURG for MSG_OOB.  This uncommon u=
se is a
> > > +    * Sets the child to receive SIGURG.  This uncommon use is a
> > >      * valid attack scenario which also simplifies this test.
> > >      */
> > >     ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
> > > +   ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
> > >
> > >     ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > >
> > > -   /* Waits for the child to send MSG_OOB. */
> > > +   /* Waits for the child to send data. */
> > >     ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
> > >     EXPECT_EQ(0, close(pipe_child[0]));
> > > -   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
> > > +   ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
> > >     EXPECT_EQ(0, close(recv_socket));
> > >     EXPECT_EQ(0, close(server_socket));
> > > +   ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > > +   EXPECT_EQ(0, close(pipe_parent[1]));
> >
> > G=C3=BCnther's FD cleanup closes pipe_parent[1] earlier.  Git keeps tha=
t
> > close without a conflict, but then this final write fails with EBADF.
> > The close in your patch is already in the right place so I'll tweak the
> > patch in my -next tree for that.  See
> > https://patch.msgid.link/20261104-selftests-refactor-v2-15-c52f23f7ce33=
@gmail.com
> >
> > >
> > >     ASSERT_EQ(child, waitpid(child, &status, 0));
> > >     ASSERT_TRUE(WIFEXITED(status));
> > > --
> > > 2.56.0.611.g1030f0b940-goog
> > >
> > >
