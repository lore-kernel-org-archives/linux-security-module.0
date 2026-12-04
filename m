Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404089;
	b=r7eta8WknLC35QAsMRKhmZb1hAPk50nzvPagtyQRmab9HUFRd3OUQ/XqsYuepEkIi87b
	 aytoZtPxRr+BQBPckhCcvclbilsJucEqC/wX3e7bXAGg+6oqtc6lOSzrOJYQOoYoPy3eV
	 Brqu36tVmzA2FB9Aghjd1jETK4WOzwNgro4IBZ4/n/7HrP8ymB1KNlTsNnh4q1tsAe2LO
	 fnxsOANGNmlJ4MIuJqI0lnMPtxhU0udsQ34gIxUovkL4XcnNesUy/QXqQAuSfZgGjrjlv
	 ZIDcpUZVgk/oS7ESnewp9Hfxu3s0qC29unp1XxMLlnQkH4oNk+fJs6Ve0tqr0mxZyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=gP0NHW7eLual97TG0AbgZWntEvhtZyCyqakjkMfr+rE=;
	b=11V6ssXw5zH6vsw327ahT08dz7oD5ObBMXTEVxic1yikN35m5VNN93uKX4UHW/OXA4Og
	 DHNqtaAuOGFc/2hopW5K6hE4w4MnFyfMGsE5+QOV/XpbegZpUMWY/S20+0NOkNpkSW/hk
	 2/i3zgmmlDhlAQWMlpJmR9ZL2u/I+oRXfEfjwLGDVhBZ8r7qMSTusyd9FZUy5r6FO1UPP
	 iFI05nWmtyfgnIAMwYCX5TdWZnls6rm+ZQKxssqYGXsuFmN3JsltfDmn5ShQc5YfphUPG
	 3B57iDFAioBgQJiL43f5r5hZyCKylVF7pyTc/jPwBFsC6ZmnKpbD2M9sfCjNnhuT9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=VaqVejgM;
	arc=none smtp.remote-ip=84.16.66.174
Received: from smtp-42ae.mail.infomaniak.ch (smtp-42ae.mail.infomaniak.ch [84.16.66.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B94606A33E
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 17:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B94606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=VaqVejgM
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgycQ0dPlzsCQ;
	Fri,  4 Dec 2026 18:08:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796404085;
	bh=gP0NHW7eLual97TG0AbgZWntEvhtZyCyqakjkMfr+rE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VaqVejgMrQOcOIQCJxw7IdIii0pLk5Z9hA3L3kVfJkufi/QAP0uILc/dAgonI2KE1
	 xdC8F5zpG85skhx/DFkBOaC69F8u9gpHKFEw9e8PsHbtwA4Pn8G5kyi7oqSHp9AT/2
	 tocKRXcXVKnZ/F3kpKcCrKiMLowShg1tifOjDAV4=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jgycN6TH8zllC;
	Fri,  4 Dec 2026 18:08:04 +0100 (CET)
Date: Fri, 4 Dec 2026 18:08:04 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Shuah Khan <shuah@kernel.org>, linux-security-module@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
Message-ID: <20261204.do2Xi4yee5ah@digikod.net>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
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
In-Reply-To: <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
X-Infomaniak-Routing: alpha

Could you also check that waitpid() returned the child PID before
looking at status? In cred_transfer and several FS and network tests,
the wait check is still an EXPECT. If the wait fails, WIFEXITED() can
read an uninitialized or stale status. Retry the wait on EINTR where
needed.

On Wed, Nov 04, 2026 at 10:09:11PM +0100, Günther Noack wrote:
> WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
> wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
> that a signaled child does not also produce a misleading exit status
> failure.
> 
> Signed-off-by: Günther Noack <gnoack3000@gmail.com>
> ---
>  tools/testing/selftests/landlock/base_test.c |  2 +-
>  tools/testing/selftests/landlock/fs_test.c   | 10 +++++-----
>  tools/testing/selftests/landlock/net_test.c  | 14 +++++++-------
>  3 files changed, 13 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
> index b1a729b94e7b..4cb30b943aa8 100644
> --- a/tools/testing/selftests/landlock/base_test.c
> +++ b/tools/testing/selftests/landlock/base_test.c
> @@ -637,7 +637,7 @@ TEST(cred_transfer)
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Re-checks ruleset enforcement. */
> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
> index fe1ca9c2d949..183dfc42895c 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c
> @@ -4640,7 +4640,7 @@ static void test_connect_to_parent(struct __test_metadata *const _metadata,
>  
>  	/* Wait for child. */
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Clean up. */
> @@ -4739,7 +4739,7 @@ static void test_connect_to_child(struct __test_metadata *const _metadata,
>  
>  	/* Wait for child. */
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  }
>  
> @@ -5409,7 +5409,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
>  	}
>  
>  	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
> @@ -5431,7 +5431,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
>  	}
>  
>  	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -7985,7 +7985,7 @@ TEST_F(audit_layout1, resolve_unix)
>  	}
>  
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
> diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
> index 51bcb4740dde..e194fd78d8a1 100644
> --- a/tools/testing/selftests/landlock/net_test.c
> +++ b/tools/testing/selftests/landlock/net_test.c
> @@ -903,7 +903,7 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Closes connection, if any. */
> @@ -1274,7 +1274,7 @@ TEST_F(protocol, connect_unspec)
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Closes connection, if any. */
> @@ -1373,7 +1373,7 @@ TEST_F(protocol, tcp_fastopen)
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	if (client_fd != bind_fd)
> @@ -1528,7 +1528,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		_exit(_metadata->exit_code);
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -1571,7 +1571,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		return;
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -1642,7 +1642,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		return;
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -1677,7 +1677,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		_exit(_metadata->exit_code);
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  }
>  
> 
> -- 
> 2.56.0
> 
> 
