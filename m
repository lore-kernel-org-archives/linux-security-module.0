Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527512;
	b=4HikHpjgW+xVb2e157E31At1lxAjmI8bTcQujwsM4GuFAqAWAjBXWhJ+vEfVuYySXNXM
	 v/Q1xLBkXeNMg6XNmwzbpw3YGRU/7zhBZo9brUFXPv2rad/josno6y23IqmbJLp4QdD8I
	 eM28qTCZ/9qUo9cQA8OgXekXYQJBexlGPCKeSejkL094Ex+gt8jazRxhpT7Ab48ZgHYGU
	 rnA453DX6CdWsG151nebBe76hLyVj+FpzWtz6BDvwus01RoEo5O9fQcQUH/R3ru468cUX
	 yYBhWKlUtcDl8b5UAXTzWQi+mU+1ZSjPU08nZLytDMGcNQxWazOILPB9B2oBo50oBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TGFgciSQPEava3sMj078fH4T39Z0NANgRcuzZO4Z4eg=;
	b=U/+BwGkGFLB0Z8tNFH/X6N8Zq+S6JqK2wFNQbr+0Bt4JckYvNXstX5i9lBzdi34uNBI7
	 fxI/Ze9uNvqk/+kZW+45eiMQQ6p/EnK5LGT/nT6WxAptVzYxH+0QQex40nSZfCmq3D8Oy
	 CEgFK3973CDgKLKcQGCOZMU74W4jrAbR26JUX1k6IhkqRmw9hVTcdrmm+sgT6Qj+AsJHH
	 WmNkk7sAgKiu0cgknsI/0//8obDx8f2eu0mj3Y/ZAzazWZsVAxtkw6XtloVJfo9QWZ2iT
	 gJqkazUxMx+wJqZz/Xaz9/J7hHVe188x5l1yu6L5vk47PDe11PGdVHqlwmblgcqLEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqArQ9DA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0916073644
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0916073644
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqArQ9DA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a358881793so666830f8f.0
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527510; x=1798132310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGFgciSQPEava3sMj078fH4T39Z0NANgRcuzZO4Z4eg=;
        b=XqArQ9DAIK90x3lEpe6VOJyvPFVrJWoBNG93f6ifqi2OnUbUcDxZrRY4ur06mhlvRO
         4m535E0rhd/ZZz2kA/pny52eDRbLihmQPnWYIs3ZoTTD07TIEocnSadHWW8fjmHXA95/
         q/e4g/t0N5/G9946AJyGJnuPlqFgG13EesrVUWyegyF7DFvyV5P/wEoH4XD+jcebAFaf
         6GhODe+Md8Si2tkJq9lBMG475GUSLB8nC6B8ogvCpFCHaFqn+F45or000NUxf75l9GP0
         6tJJX8+fz9U+IH/BvPW+vPzWFgLxfMrvkr+1vqbnA7Qw2Mr78m2harBVLnHFA3zME2uy
         KtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527510; x=1798132310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGFgciSQPEava3sMj078fH4T39Z0NANgRcuzZO4Z4eg=;
        b=KXWho+g3BLyyf2HpB97CW9I726txJvAm9LkrB+3jxtwq6XYTcBEhOtDKLQVrdvdC14
         ZWclLDIxvAEJ3c44/POc1+EiuC1cd8jZXJ27StY6lxEdoJUbFkyRmcM1BYioBxX+wpIn
         sUnorvCETW7+2aE5GV1vKw+t1b5LXFIth06Lrb/hQ4QhdLIzlYNX9rUZbsNGDHXUAXkl
         3lITn/NYn15+PVHhVZ+/rbuYC36MaB7dJv7Q7i4SFiFYN2DSADlXCi1UYgJZ+aADrEuu
         Bp935Dp95Zky7MkYDXAbYmWxgNGY+Cnz8Qg8t7+gNgXiJNakI3+fgnvcmFKAmZ1FDCh+
         ReDQ==
X-Gm-Message-State: AB4q+uF5TdfiGVgzwkCmHPFqCrV/+545mOadwyvfvT0U/qP+x4j3N2Ke
	G6YMgwlj1coBr/YsJJL+LhpJDKK1HLomhlffxFvlOs56/1Ek2pQnMFe7
X-Gm-Gg: AZFdTZcG6zZXGjyX4O5/0kho+qZceLrnBMSNev4JV/7MgBvulnbEctZ8Hw11P8e6TW8
	FN7/kE1uFCkBbebEi2m/wtrNAOhcNIKfE2zrhLUlsyaWHwLtSw7onx7K545hV8pnbjzbOSV9JBL
	Bt8RlwI4kFF6Q8Ckx7T0RlSxA+CGx+89xoE+6SZdXDVZX+vp2Xa8NmRGWC0WPfPy/C2Ou8vxW8n
	ZXTNQF3HFrNLu8nNMj2/8Ug4rwfQbSEG2y6QVlkQsPZNSe3faX7tYPw2unVrG2an14ynObry9G7
	lzh1CVrmzppHcF11qcBvAAoK4oNV12LznOA6IpZL76G2JiOFl5tO0xd8/A9/9h5xQtjc+542DD3
	LZFAi4bItB4U4aHuYe9q2w27hJOsBq0VQEnyBKQnJnfRvW8Y07C1n90xQPZD5XrnrBhA4q68afc
	XUD6YlhRkklRqLvOOBF4siVv4HiCdRLIa8vxhDyBIBFyv2Ji6Qp8Pepm7cPPE9Lv7bdiv6h7Te1
	AYHuQoGSUHRvMZr8IshgQays72ruZg0KjFHgBk1yTCCbISohSi9bhJqPzlqYfoQAsQM8BeZD+UX
	8bUV/2WPgWXh/J5aBQ8STLcG79Ei8PaaEz55xrhZy3MokgH37s1+Ui5VmzY0bAVe7zz1+Vvdz7M
	=
X-Received: by 2002:adf:e014:0:20b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4ec1df51ad8mr3760538f8f.56.1797527510241;
        Thu, 17 Dec 2026 09:11:50 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm14470656f8f.38.2026.12.17.09.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:50 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:05 +0100
Subject: [PATCH v3 15/27] selftests/landlock: Close leaked file descriptors
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-15-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Several tests do not close file descriptors they open: the /dev/null FD
in restrict_self_fd and restrict_self_fd_flags, and the parent's ends
of the synchronization pipes in various ptrace, audit, signal and
abstract UNIX socket tests.

Close them once they are not needed anymore.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c                |  2 ++
 tools/testing/selftests/landlock/base_test.c                 |  4 ++++
 tools/testing/selftests/landlock/ptrace_test.c               |  4 ++++
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 10 ++++++++++
 tools/testing/selftests/landlock/scoped_signal_test.c        |  1 +
 5 files changed, 21 insertions(+)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 325fbb9ca297..b38d0c5d5869 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -977,6 +977,8 @@ TEST_F(audit_exec, signal_and_open)
 
 	/* Waits for the child to terminate. */
 	EXPECT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	ASSERT_EQ(1, WIFEXITED(status));
 	ASSERT_EQ(0, WEXITSTATUS(status));
diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 0bf8632b725f..a6d355807dab 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -352,6 +352,8 @@ TEST(restrict_self_fd)
 
 	EXPECT_EQ(-1, landlock_restrict_self(fd, 0));
 	EXPECT_EQ(EBADFD, errno);
+
+	EXPECT_EQ(0, close(fd));
 }
 
 TEST(restrict_self_fd_flags)
@@ -373,6 +375,8 @@ TEST(restrict_self_fd_flags)
 	EXPECT_EQ(-1, landlock_restrict_self(
 			      fd, LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS));
 	EXPECT_EQ(EBADFD, errno);
+
+	EXPECT_EQ(0, close(fd));
 }
 
 TEST(restrict_self_flags)
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index eb36d4d1ceaf..4fd2b440aa45 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -288,6 +288,8 @@ TEST_F(scoped_domains, trace)
 
 	/* Signals that the parent PTRACE_ATTACH test is done. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 
 	if (WIFSIGNALED(status) || !WIFEXITED(status) ||
@@ -422,6 +424,8 @@ TEST_F(audit, trace)
 
 	/* Signals that the parent PTRACE_ATTACH test is done. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	if (WIFSIGNALED(status) || !WIFEXITED(status) ||
 	    WEXITSTATUS(status) != EXIT_SUCCESS)
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 67fcc3380238..df41da5f2ab0 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -156,6 +156,7 @@ TEST_F(scoped_domains, connect_to_parent)
 
 	/* Signals to child that the parent is listening. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	EXPECT_EQ(0, close(stream_server));
@@ -263,6 +264,8 @@ TEST_F(scoped_domains, connect_to_child)
 		EXPECT_EQ(EPERM, errno_dgram);
 	}
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	EXPECT_EQ(0, close(stream_client));
 	EXPECT_EQ(0, close(dgram_client));
 
@@ -433,6 +436,8 @@ TEST_F(scoped_audit, connect_to_child)
 	EXPECT_EQ(0, records.access);
 
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	EXPECT_EQ(0, close(dgram_client));
 
 	ASSERT_EQ(child, waitpid(child, &status, 0));
@@ -637,6 +642,7 @@ TEST_F(scoped_vs_unscoped, unix_scoping)
 	ASSERT_EQ(0, listen(stream_server_parent, backlog));
 
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	EXPECT_EQ(0, close(stream_server_parent));
 	EXPECT_EQ(0, close(dgram_server_parent));
@@ -779,6 +785,7 @@ TEST_F(outside_socket, socket_with_different_domain)
 	} else {
 		server_socket = socket(AF_UNIX, variant->type, 0);
 	}
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_LE(0, server_socket);
 
 	/* Server always has a domain. */
@@ -791,6 +798,7 @@ TEST_F(outside_socket, socket_with_different_domain)
 
 	/* Signals to child that the parent is listening. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	EXPECT_EQ(0, close(server_socket));
@@ -1139,6 +1147,8 @@ TEST(datagram_sockets)
 	 */
 	ASSERT_EQ(1, read(pipe_child[0], &buf, 1));
 	ASSERT_EQ(1, recv(server_conn_socket, &buf, 1, 0));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 
 	/* Waits for all tests to finish. */
 	ASSERT_EQ(child, waitpid(child, &status, 0));
diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 47307dd2e242..0f88a6af9c72 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -1120,6 +1120,7 @@ TEST_F(trace_fown, deny_scope_fown)
 	ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
 
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 
 	/* Waits for the child to send MSG_OOB. */
 	ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));

-- 
2.56.1

