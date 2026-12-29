Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561953;
	b=kKLfI2mLsePhNu1E/WPaDwPsOlTpp0/K69f2EtTzWAu28/nCfiyv7v3G/+do0ANRX1be
	 GylFc7Dzbsp5/EGRWebjvZQZX7ZWTsgeSS99SkEDaye6Fw7GdJ01Fq+mjc3IwZ0g5DCrq
	 iC/XghMqYQVeHelxGwZQn6bSOLKAVQHhsNsblHfGqJ7vpKSYPOzfZ2UOS5Io6PKxbUXkI
	 x/7+zwz1seJ5GYdYOZ/zgX8F5AsOaD/oaflBL3KhrpEcIcG9+aXhbUfwWr8aIu+7X6qds
	 rapa5V7z5bUlMMAbIGeyY1HGx4a8Y8qbavkwV0OLlLdsvKULgsKWkWuQULl/lG9Izwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
	b=ZQE63VzCY2fTM7HQnm1KrknLm+wzIFA+VVGHG5ravHKVtTIKKhs+kvHUcwf/LxgPWERM
	 vdKKwOt3ES52aXwIpLa841MW4QemUkWBXeAoDGRIkeJSF9VrmtwaXItALr2p8Sti0/NS4
	 R6N5JNAv35PnMDUZgEPH9prTAiRGFopc4GIpYwbvGcSeh4I8NlWMefhsdTD3v3zyQHCpL
	 v6lMPXX++p2dwajOOjn/mJN06SQhU/hDOUKjCpAoEyJLELvc0BTu5pGflu9GCjgVP1+Rd
	 D95t3G1tA4YNceBx3KvwixMU+NsSKx5q5CtfFsjq7YqB62s3n4tp+Aw8+oXPQVyhj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uii3kSuE;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14492606A684
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14492606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uii3kSuE
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2632567a91.3
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561952; x=1799166752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
        b=Uii3kSuE2cqDBXG1OP+/3e4xszqHE/wrL+h1uOqKOar52YZWg2qUg0GneZkBawE6tt
         k5EAgBzbzLzFThJ2/lFdruvCEFmnJCimjJVekNI1zd8mP0MwAt1Qa5JHOUtTiO4LMbnP
         31sSsG/E0KSTU8OS4kcgWdu+m/+CyriLW/MwndQVFE2oKJgphasTCa8/oxKAPUPhKJcv
         K46cfwnze7srX8U1kfkfAZZLVgDA5439yJ414Tdx5BK5+H06BjFAi0TljYlMGNhuuShj
         la0/TchfN9bGI7OCk2TG8aPyF1Dh5OOHPDs/9+6hs4NjwOp+ON4ou6yk6e4jj1SAa0nw
         BmbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561952; x=1799166752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
        b=Te9RaWj/qswzdPkWBOr8RYBcYaNrn5X8Ts8uZYFNwiS2ITgKyqbAYCXK6ex4EEFWrK
         m340FIYURaU0H4hPegBnn1oLTTDecCyBfQyrk0ZZH1y6eXJvaFuT/MxlazEjpMsG5dyK
         5uc63c17B5VMsPyi+LL+jn5/hH1aRfBBYA9ZQUzCo2NGYE3+zB9LnfjaQlNQdLO7eBgE
         zR7W1u8gRiGk8clwA7BpOMvZGvjN1hz/3Wyxrg+cNaR+Em9uDwNnrl6tZCoVGnX2P7ij
         THt0j31Q9i6dISDhEqWeIzf5cWQI2TtfyhUnAFFm/Pmk8ExXsaPEH+wn3YD/aWVzeH1l
         YI/Q==
X-Forwarded-Encrypted: i=1; AL+hErEYP+ydiUXEBosDZ8UfKqqcbWYPXeu8zfyu5JKpURX5vuWdJm5mL/GUM/CUWdyH8BeuD7fAfBjIkTnGuwJv28FidNUVHQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE+KwiJH1P90X+2IH1ZmFgQhJnMUkAyXiarjiuOF29mfyxvS6x
	No7dI3rvOxJsWsRcrmVJpkmc4SiS2rewUuOzHDqAtIw3HpQXX/R5oBUm
X-Gm-Gg: AZFdTZd8VIZu17vkw//d9YVSSTPFDnt49OQC7nE0gLmV64K2Uzccj1eT1QytVCygcqR
	Z36UxQuvw88pMPTUWViQuNgEHjJng77TELm+WODiz7jyYa8WZ76tWsZbvVGuJ+Qga8FLqA4QgEg
	WexSebBKLERYt2y0E/yjpKAfG5T6BlOQOPL8KBObDx/qC/O8XcsL5dSmyccdk3ZufgVNupED99E
	4ZHm23kPZh3yMjZzF1PTp7tRgJClXM+RySZM/+WSRKiz+pspu4tMY58TcJW5tL2Z06hlLQXYHHj
	7c0ez56diIPjlI//dtC8TB0TWgRRmh0z6ykzykwcQzBCo0SM0Tb2H7rBHaJ8ro/HDbeEDGpUnrO
	TphyRCpfHd6TnIw6y6O7BQnsFO6JyPCQgpPSMML3/piGnE2iRdqUnDp7LqY8TDj3I4nsgaEiIDo
	yiZ3J6qrEKezHGIAJVKpG+novdhLRjG5ijMlgYknwdAusvDwFgn0qexOaS/o1GABtps/qg45TOv
	7M0gnuRo2y319fn0Vnu+awulnv6Tw1XceItNOTAmAF7Xtwy+teM8K8OLar6geAJXgCJUdmyL8U6
	fi2tLDXUvfbRSwiOL7OZJyy/B6L4qbSWuYn2TaM4LwPiWq+POx+PW2CQn3UTVLc0t3JLe8awNQK
	1lRGLaZae8h1b8T2YXs2xBYefpuDs0woPZNOO440T0lLRv6Uj2ZP01R/xRtWkMJSRZonTOkL64e
	o=
X-Received: by 2002:a17:90b:4407:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3bbbb7d1fb9mr18086989a91.40.1798561952273;
        Tue, 29 Dec 2026 08:32:32 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:31 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
Date: Wed, 30 Dec 2026 02:32:08 +1000
Message-ID: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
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

With Labeled NFS (RFC 7862), a client can store and fetch the security
labels of files, but the server does not know the label of the process
making a request. Only the clients enforce the MAC policy.

This series adds the "Full Mode" of RFC 7204: the client asserts the
label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
as that subject, so that the server's own policy is enforced as well.

 - 1-8 are the server side: label assertions, acting as the asserted
   subject, and multi-principal authentication, with which a label is
   only believed if a trusted host vouches for it.
 - 9-12 are the client side, with a new mount option, gss3label=.
 - 13-14 are documentation.

No labels are used by default: the server refuses labels unless
gss3_label_policy is set, and the client asserts none without the mount
option. The server only accepts labels with SELinux.

The client and the server can be merged separately. They are posted
together because neither can be tested in-tree without the other.

The client needs support for version 3 contexts in rpc.gssd and libtirpc,
posted separately.

Known limits:
 - NFSv3 works, but has no file labels.
 - pNFS and LOCALIO are not used on mounts with gss3label.
 - Not tested: NFSv4 migration, and refusing labels with Smack.

Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
kernels and earlier versions with KASAN, lockdep and kmemleak.

AI was used to prepare this series, test and review. Claude Opus 5.6.

A follow-up series will add RPCSEC_GSSv3 structured privileges and use
them for server-to-server copy.
