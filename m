Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453016;
	b=bmjyhghDQETgctrrRbI726ugUapZ9aGkU0zwiVy5POJWO21YsSOnDiSlDeAUc4oZBRcl
	 b7uxulD/KQnMq+Dl2oBbkWfoO53JLhw5V2DuwK7Q0gTaEH2QIpRmvcPgHmRnaXfiV1jHl
	 YEcHprE6HNWzGBVx6qEROX6YXF3qWoBvrx46NDqlVZrXMnNtKSZO8/x3GRhss+tWkKj45
	 2sm20X9OSHsEceOkdc2SKTBgxiYJkejm8k1MKu2cYjk9pgBxD2ElX5O8RbEpJyspZoqLk
	 Il0m/MshjN7dNCZmgNpG3WnaynroGJZo+8S69dGNCGE//y/6S6l86SD5fKW/4IJLjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=gRkfvXjbR1WNRQwVB9lchUUojrTxmFWfWuzrss0zhf4=;
	b=L4Bolq/BxFNIkxm75LXK+qf6S4aO0FDlDe8cWP5cXmONhpDLExWLNZo1uPnW5WnlupqY
	 CCC7zUMid4bgimlTzEz2hG6CQ1R0C2oNetyiyqQd+RfZolF9164dpir1vvtd+ANVbc6Ep
	 oubBd0ID66bt9uI5uVtQvBcPvrN21q4WnG12uIFakZ+gYHf1AOECSkyoVvXR4P/72QsJb
	 2c/Lv88CnNwk9jxOlASKChZxp53XIFKFdYW7+dliRYAiMWfsHPafGtmNna/kg2K9XWBXw
	 ngMDRubQX6azLyYvi/w7tYxHsiUuKRd8/2rJzBmZU2Qx5NPiLC7Kk6kjZF/IkItLb4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=0hfoEf2k;
	arc=none smtp.remote-ip=185.125.25.14
Received: from smtp-190e.mail.infomaniak.ch (smtp-190e.mail.infomaniak.ch [185.125.25.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E61606A69F
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 20:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E61606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=0hfoEf2k
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqQWy3JGtzq5t;
	Wed, 16 Dec 2026 21:30:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797453006;
	bh=gRkfvXjbR1WNRQwVB9lchUUojrTxmFWfWuzrss0zhf4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=0hfoEf2k+fBooAXL1Tr1Rt87qCB7YWgQJWoWNnwEIUn3oRFCHAnGwcm7ZgppCKw6l
	 dHoe5Hnp0odQk1kBzPqej2tgr3e309ux0p9T6ESgNS2EB8kWiPvCtkCTtSuZ4cTlfK
	 Q1iAdBpztM44sfvC9KJMvq89+xRChEO/K8AHtk2g=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jqQWw50rczVqf;
	Wed, 16 Dec 2026 21:30:04 +0100 (CET)
Date: Wed, 16 Dec 2026 21:30:00 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Jakub Kicinski <kuba@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v1 net-next 1/4] selftests: landlock: Replace MSG_OOB
 with O_ASYNC+F_SETSIG.
Message-ID: <20261216.uoTo9iaTh6la@digikod.net>
References: <20261116021845.2533130-1-kuniyu@google.com>
 <20261116021845.2533130-2-kuniyu@google.com>
 <20261207.eZafai1quo7i@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207.eZafai1quo7i@digikod.net>
X-Infomaniak-Routing: alpha

This patch is still in linux-next and it's conflicting with another one.
Could you please fix this patch (see my review), either directly in the
commit or with a new version?

Regards,
 Mickaël

On Mon, Dec 07, 2026 at 10:14:15PM +0100, Mickaël Salaün wrote:
> On Mon, Nov 16, 2026 at 02:18:18AM +0000, Kuniyuki Iwashima wrote:
> > AF_UNIX will drop MSG_OOB support.
> > 
> > scoped_signal_test.c uses MSG_OOB in fown.sigurg_socket and
> > trace_fown.deny_scope_fown to trigger SIGURG and exercise
> > security_file_send_sigiotask().
> > 
> > The same hook can be exercised via send_sigio() with a plain send()
> > by setting O_ASYNC and F_SETSIG with SIGURG on recv_socket.
> > 
> > Let's replace MSG_OOB with O_ASYNC and F_SETSIG so that the tests
> > do not depend on CONFIG_AF_UNIX_OOB.
> > 
> > Note that with O_ASYNC set on recv_socket, closing client_socket
> > while recv_socket is still open also triggers SIGURG for POLL_HUP
> > in unix_release_sock(), which would emit an extra
> > landlock_deny_scope_signal trace event in
> > trace_fown.deny_scope_fown.  Thus, the child waits for the parent
> > to close recv_socket via pipe_parent before closing client_socket.
> > 
> > Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> 
> Looks good to me but please use the "selftests/landlock:" subject
> prefix.
> 
> > ---
> > Cc: "Mickaël Salaün" <mic@digikod.net>
> > Cc: "Günther Noack" <gnoack@google.com>
> > Cc: linux-security-module@vger.kernel.org
> > ---
> >  tools/testing/selftests/landlock/config       |  1 -
> >  .../selftests/landlock/scoped_signal_test.c   | 55 ++++++++-----------
> >  2 files changed, 22 insertions(+), 34 deletions(-)
> > 
> > diff --git a/tools/testing/selftests/landlock/config b/tools/testing/selftests/landlock/config
> > index 5568d7a4b2d7..fb617c1a4ce3 100644
> > --- a/tools/testing/selftests/landlock/config
> > +++ b/tools/testing/selftests/landlock/config
> > @@ -1,4 +1,3 @@
> > -CONFIG_AF_UNIX_OOB=y
> >  CONFIG_AUDIT=y
> >  CONFIG_CGROUPS=y
> >  CONFIG_CGROUP_SCHED=y
> > diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
> > index 259cdcc8aa5c..c4c365007370 100644
> > --- a/tools/testing/selftests/landlock/scoped_signal_test.c
> > +++ b/tools/testing/selftests/landlock/scoped_signal_test.c
> > @@ -405,24 +405,6 @@ static int setup_signal_handler(int signal)
> >  	return sigaction(SIGURG, &sa, NULL);
> >  }
> >  
> > -/*
> > - * MSG_OOB might be disabled in the kernel via the CONFIG_AF_UNIX_OOB
> > - * switch, so this function can be used for probing for its availability.
> > - */
> > -static bool has_af_unix_oob(void)
> > -{
> > -	bool available = false;
> > -	int sp[2];
> > -
> > -	if (socketpair(AF_UNIX, SOCK_STREAM, 0, sp) == 0) {
> > -		available = (send(sp[0], ".", 1, MSG_OOB) == 1);
> > -		close(sp[0]);
> > -		close(sp[1]);
> > -	}
> > -
> > -	return available;
> > -}
> > -
> >  /* clang-format off */
> >  FIXTURE(fown) {};
> >  /* clang-format on */
> > @@ -473,8 +455,8 @@ FIXTURE_TEARDOWN(fown)
> >  }
> >  
> >  /*
> > - * Sending an out of bound message will trigger the SIGURG signal
> > - * through file_send_sigiotask.
> > + * Sending a message to a socket with O_ASYNC will trigger
> > + * the SIGURG signal through file_send_sigiotask.
> >   */
> >  TEST_F(fown, sigurg_socket)
> >  {
> > @@ -485,9 +467,6 @@ TEST_F(fown, sigurg_socket)
> >  	int pipe_parent[2], pipe_child[2];
> >  	pid_t child;
> >  
> > -	if (!has_af_unix_oob())
> > -		SKIP(return, "CONFIG_AF_UNIX_OOB / MSG_OOB not available");
> > -
> >  	memset(&server_address, 0, sizeof(server_address));
> >  	set_unix_address(&server_address, 0);
> >  
> > @@ -521,14 +500,14 @@ TEST_F(fown, sigurg_socket)
> >  		 */
> >  		ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> >  		/* May signal itself. */
> > -		ASSERT_EQ(1, send(client_socket, ".", 1, MSG_OOB));
> > -		EXPECT_EQ(0, close(client_socket));
> > +		ASSERT_EQ(1, send(client_socket, ".", 1, 0));
> >  		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
> >  		EXPECT_EQ(0, close(pipe_child[1]));
> >  
> >  		/* Waits for the message to be received. */
> >  		ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> >  		EXPECT_EQ(0, close(pipe_parent[0]));
> > +		EXPECT_EQ(0, close(client_socket));
> >  
> >  		if (variant->sandbox_setown == SANDBOX_BEFORE_SETOWN) {
> >  			ASSERT_EQ(0, signal_received);
> > @@ -560,20 +539,22 @@ TEST_F(fown, sigurg_socket)
> >  		create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> >  
> >  	/*
> > -	 * Sets the child to receive SIGURG for MSG_OOB.  This uncommon use is
> > +	 * Sets the child to receive SIGURG.  This uncommon use is
> >  	 * a valid attack scenario which also simplifies this test.
> >  	 */
> >  	ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
> > +	ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
> > +	ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
> >  
> >  	if (variant->sandbox_setown == SANDBOX_AFTER_SETOWN)
> >  		create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> >  
> >  	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> >  
> > -	/* Waits for the child to send MSG_OOB. */
> > +	/* Waits for the child to send data. */
> >  	ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
> >  	EXPECT_EQ(0, close(pipe_child[0]));
> > -	ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
> > +	ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
> >  	EXPECT_EQ(0, close(recv_socket));
> >  	EXPECT_EQ(0, close(server_socket));
> >  	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > @@ -1085,11 +1066,15 @@ TEST_F(trace_fown, deny_scope_fown)
> >  		 */
> >  		ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> >  		/* Triggers the asynchronous SIGURG to this file owner. */
> > -		ASSERT_EQ(1, send(client_socket, ".", 1, MSG_OOB));
> > -		EXPECT_EQ(0, close(client_socket));
> > +		ASSERT_EQ(1, send(client_socket, ".", 1, 0));
> >  		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
> >  		EXPECT_EQ(0, close(pipe_child[1]));
> >  
> > +		/* Waits for the message to be received. */
> > +		ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
> > +		EXPECT_EQ(0, close(pipe_parent[0]));
> > +		EXPECT_EQ(0, close(client_socket));
> > +
> >  		_exit(0);
> 
> Could you use _exit(_metadata->exit_code) here, as in Günther's
> child-exit cleanup? See
> https://patch.msgid.link/20261104-selftests-refactor-v2-2-c52f23f7ce33@gmail.com
> 
> >  		return;
> >  	}
> > @@ -1114,19 +1099,23 @@ TEST_F(trace_fown, deny_scope_fown)
> >  		create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
> >  
> >  	/*
> > -	 * Sets the child to receive SIGURG for MSG_OOB.  This uncommon use is a
> > +	 * Sets the child to receive SIGURG.  This uncommon use is a
> >  	 * valid attack scenario which also simplifies this test.
> >  	 */
> >  	ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
> > +	ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
> > +	ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
> >  
> >  	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> >  
> > -	/* Waits for the child to send MSG_OOB. */
> > +	/* Waits for the child to send data. */
> >  	ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
> >  	EXPECT_EQ(0, close(pipe_child[0]));
> > -	ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
> > +	ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
> >  	EXPECT_EQ(0, close(recv_socket));
> >  	EXPECT_EQ(0, close(server_socket));
> > +	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
> > +	EXPECT_EQ(0, close(pipe_parent[1]));
> 
> Günther's FD cleanup closes pipe_parent[1] earlier.  Git keeps that
> close without a conflict, but then this final write fails with EBADF.
> The close in your patch is already in the right place so I'll tweak the
> patch in my -next tree for that.  See
> https://patch.msgid.link/20261104-selftests-refactor-v2-15-c52f23f7ce33@gmail.com
> 
> >  
> >  	ASSERT_EQ(child, waitpid(child, &status, 0));
> >  	ASSERT_TRUE(WIFEXITED(status));
> > -- 
> > 2.56.0.611.g1030f0b940-goog
> > 
> > 
