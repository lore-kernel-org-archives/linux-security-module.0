Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562010;
	b=dBQDY5t968LMRaCZfj7tasZGJVyNlIQPJNWbuNfdVmH1hHlBdmePczHd/A8Fr4ZFCAi0
	 0lz/lX18iP8s6JzBnkoQJh9pQ2TAKU7US1aW+MPDYzKV/ta3yXcaG9wlleYQyh5IKhe5+
	 Ya7Swy6OjEadIz6MZVJwF7Gc0C24mcE3okx/4UX0uk5el9fIxMmybKljL7bNnPKqeApIF
	 Qr2G/XydRbkoomxA11x3grFPilTtH/KDsjVC8pe7dKmBPtoaoKO978i2UHEykd0/2piqj
	 O8tHHhLFOnxQFNALiXiY4BXHRN+PTRMS//l5d0aMuwQLm6bNfj/qwrK2oUn3Dh9vuZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
	b=czXwzdJH9swEWJrsXxMWhFHr1esZxhfs803Q9o0U+q1QYJXtdlYqio4fD7bZCJ6xgK6i
	 DjrFRugBTFcZ553H2WR2N6qloP3t8msHaYsU5v4y1H+TPXufSB7trnKAarlWqFyqP+wGz
	 bb6IYelVlRwcxzI3ya/F/7aQpGn3mLhP9GCf1LPMY8CsTWCA2cDbQKJHxCx/LVdTqGIy+
	 NYFblkxtjknzAm0u/wCHzJssXi5H0T0AdAvo+CSwQepIg8z210q/lVAnMmmIKlfesjK88
	 ERSdihYGPfN/ayXnHSrSyqTNkmVSNsz3WOtkc83YPcb7ZqA9hZDnVD88NRi3D4tOdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcZm4Dz8;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063BF606A685
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063BF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcZm4Dz8
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb73499772so4139912a91.0
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562009; x=1799166809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
        b=KcZm4Dz8fFnNlFvD12f/65cHk0mYK/D++G158i3qoPUGg2pEi2jcBcUmNQ1ZTsERnz
         MjWuwrzQlQYizG/IrH+wY+WG1xq0yzJKPBtLVcEqARUU4tx5DuuKudqrwIz+0klJTyM9
         vTD6glDH6Ch+7ad83j5PmoWYyQR3veZDg5UStv8I2trZBzM7G4TVLWSzmApjfC5mK8I+
         WU5a+w17il7AFVcX7kntGk2Kh0hhs8E2PWN3d6LGE5o5UxK/sw0L53isSAPPmsJxxmJI
         sdHcbSBQu5S/RWTb4oWstHMEnOwome8LcFe5bChjSr4wvqnGjvXLRVaPEkBiq9SJkdXS
         OKoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562009; x=1799166809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
        b=T3+Y2Wpc/aOpcEJNNTM7bgF4Z0U+xM8hTBuY1Y9caZQbV58vmWi5gM5fQSb1x7aZZb
         MMDHV2qY9a/X5Op5LSrttYc99FmCxN0Q4l68L3iUEWRUwM6S29xFbmkczRdR5Wuz9UBc
         wV80tH48a6CMBvq9fW9kK4wvJTsyLrZNi0K76M9tfBRd+feG34QH/lpC8/44vvQhlj7i
         WJxgcuWof7OWE3JsnSOIcXp3o9+hIk3f7KvCVG3wCCAC0zBdymtNc2LLUEURab1336SS
         vLdMn/eK+lejSBgccAxoixokiixQVOWduiNmnrUB6srRSk+JJbAd07Y10hvt6OB4u5e4
         SNlg==
X-Forwarded-Encrypted: i=1; AL+hErFgQ83W1bldgXnjlzJnx8tGDEbVoxTw05oBzP9e8E6TfvNNR/QZ9LktpfSmk1qbmn0WrwSzmTgp4voTLWI8li32qYeduRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNNkBHF2f5Lhu4lQ26WjKWuB+ahxz2mSc7a2rwWHjtYKiWZTB/
	8lORiqPG0njqLJjcdaJM9Zgc+ej/Xk1IDtIFrVIiRdEmgZ+QflR6PxWx
X-Gm-Gg: AZFdTZe6CUb1vtDXKZ7b/bzhVS8RHY1BEZC0L1L21nr8P3ECf1Q/MYQa7/KVw5Gh/y6
	DtaFtv8FW3BZBf1G0Df6oIbjXK+aHSZP1lP0/6zfutRVEmDYgxkJj8BEphPg6enXkOT0XHhuqp/
	k6IreWVtu6Yd/fBhnoqcrMOnkYMfIxQDhmGIgWm7OqAlWUahxssP66mMCVDkMfFidGGzD7PrQtc
	1ygOduRDbova5PdO/VJkhsNl9xSSttc/Z/ziOP7mxjZdP94ITcWkmlMMoLTtNRCpxlrIlW6latc
	5dqETWgP3th7jJKyJGGPq9rv3yz6y3Roeh36BANetb474pJh2X9oAFO7ihCy68TyPYXSZQfZGQH
	9jYnOlavB9vuHfzEuSvrlTSXRar8/iZOzkQCohXpyFcpP8Ub6bqS5rjODPaL8tgcTMmft73DYWg
	pTECzlMhdoCTEK08oHYqDOXdZm8w4k0eBRuembb7zx63/gFQuWnJjPyZKBfzqEOGiLxuaSEHd2t
	KXbEynSO5/x9a5Nlb1NzikLtvPRt85k50NMR6BWsqsFEkSRB7yj8/s3g5UqNvkwCaOb00tK+t2C
	H0EcSq7W39diZurwh8C77sS4vSgZjeSwPCRuTMGzggs5GbtdhbwzAzcDKE9LjV3S52y0dq/ZHSy
	t2F3Dt3tBvnGXjzjuYhiAwfdwNlIyKdnwL6FQep6f4QqBgfZbJ/uJr8NxRAQaQLfhDYTKUkwHaK
	8=
X-Received: by 2002:a17:90a:d888:b0:3bc:8da:925a with SMTP id 98e67ed59e1d1-3bc08daac49mr14230412a91.12.1798562009224;
        Tue, 29 Dec 2026 08:33:29 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:28 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 12/14] NFS: Don't turn revalidation errors into ESTALE in nfs_weak_revalidate()
Date: Wed, 30 Dec 2026 02:32:20 +1000
Message-ID: <20261229163222.2650404-13-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nfs_weak_revalidate() returns 0, "invalid", for any error, which the VFS
turns into -ESTALE. If revalidating the root of a mount fails with
-EACCES or -EIO, opening it fails with "Stale file handle".

Return the error instead, except for -ESTALE and -ENOENT, which do mean
that the inode is gone.

Fixes: ecf3d1f1aa74 ("vfs: kill FS_REVAL_DOT by adding a d_weak_revalidate dentry op")
Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfs/dir.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 34d720c06e3c..3c0370791e42 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1908,7 +1908,16 @@ static int nfs_weak_revalidate(struct dentry *dentry, unsigned int flags)
 	error = nfs_lookup_verify_inode(inode, flags);
 	dfprintk(LOOKUPCACHE, "NFS: %s: inode %llu is %s\n",
 			__func__, inode->i_ino, error ? "invalid" : "valid");
-	return !error;
+	switch (error) {
+	case 0:
+		return 1;
+	case -ESTALE:
+	case -ENOENT:
+		return 0;
+	default:
+		/* Not shown to be stale, e.g. -EACCES: the VFS would turn 0 into -ESTALE */
+		return error;
+	}
 }
 
 /*
-- 
2.56.0

