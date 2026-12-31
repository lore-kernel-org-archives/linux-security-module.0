Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743629;
	b=thNeQeNXA25rdTDm4gmUKR1MIJsiCsEAvYz1b/fTN0AXlHf2mhDfO2R7/0x836bFvGwG
	 TeD+pR/Xd3nFjIiHyaWpAC+4uslbTej+mr3y4ED08PL8tMwwV0r7hYkgKH0eGRG4xPKHd
	 0x9O0PtbcK3aIxcfzRsvPUIvM+w2d5gdLI6xiP2ysj4V5BUdkLVKPuukyUnO49XWjWplQ
	 jO/Pf5uWj0lIQ3bGE6clEeXImx68Hse2qi0eVWTEcXeMbsB/tKMl/R1WxONWcX8oepFQ6
	 coHxZxm35NEDipy8tHhdWL8i1P3RoMJFBkHMsnFkZ9ihG/2uSIQIMgnff+lQH0g/Y4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
	b=gt1eEWSc75Niod6/TaI3/9hFrl+rJ4bN+ohvOD/+gZTC5x88PoRUNnEUVMWiXG+diVJq
	 5E30Dz9Lt5IWyxyGnQYlSCs27mwcxD+UcFxOQdQ0SqPiZHmLStZQ64yVrcxAnI2fuYBx2
	 ZCYHhatPB2XDvCSQndX3J6KcwV6qVXtW85Phm/lc2XLI2tlfZjI+IPMjHxYixpYN37okD
	 NWszSJZht+sYXjqtT8jIh+po+11NuTumxqLElwRW7E78/j37n/XOE3YqzNTJ23TMQZN6j
	 TeoW/O8fUyWRNZwAHNccWvxqWrtdSF4QS+KENg/DkinT3cLIdpj0skLs3D0brCWjllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB41606A684
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 19:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB41606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-734e9f2ab98so4896928eaf.3
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 11:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743628; x=1799348428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=ewsS2NgDm9Abvcq+0UDzzgHvwiMrrAYQRcaLZeKQH7gQzFDfEX+VHznMVPA77L4d2y
         PIXa0zzqoBFICL6TCM+cv/2d2JaJOmFDYEvt1UrboeM7GHHe+zd2tGJYk+JU3Y/Wij+y
         D5nUSCELBQF0kBy7wp6GLAA7jhqny3/8BcUd20DcR+GZnZjZpb1bGnJ1RBja+3on4bqN
         S3neXLZorlu/pDEMHvKhmaUkkvSFjyBQw90kE+QzMZSMh++AfIdC8ZfK5au8G2kw8bOV
         oqQkA4GzOdcy0S1sJh9yDe/L6nCWuH4WK32WZigZNtc51w5YFPRJcxhe9nvxWS/YNZTa
         pa6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743628; x=1799348428;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=XeRH6QzPoMD8qtB6iM494qbFazYw9c9P0UR2GyP9eAAsefqlSQ5y6artN4JrTryObg
         xh01u6fc219j2zz5DjJqkVoZGsnoDG2bh1dMoTAD1xDvg7XpLOWWJdxxc2H5zBbkaPgL
         KvYuPY4D2kuYpH9OwBf3iZrzR10QLsmCImcJvqMWPbWMocPLP6CANNB0Z3KFmWiXxCSF
         3el+otHHNQRggRtC4aaBFtdanlocFZCGKs5f+yLgnyYrKdSZLViyp9AzyefWACYCWAsE
         eTSSN13onjZBNixLEgIbZYFsMU+eH1ftMlzZ5BopeaRvkw8IscD6M1LvkOytOmmgIM6B
         wVSA==
X-Forwarded-Encrypted: i=1; AL+hErG4vUWKWV3u3afbNoZ+aH3Wl7kofHHvG2HVXLsdhpz3Gu6KOOa5DSN5L0o7YvXC9f+hTHS6r4P2o7eXq0ugbPvNnu+X79w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR6Avq1STtGVUorfNJf+dRidkFpRNcWhKNmSjCJGczE4Q9LPSy
	nWNUMS5nN237Q2fdFSR43YPt+p3px+tKyWQsC9z/bECScUYDuzGltBuY
X-Gm-Gg: AZFdTZfvat7OrFedzhyLnKfN1IEDLvtS2Lrrah0OjMIZlsgBb6gSB1Bue6+4CPzSh5M
	YychrgSwqsva2lwdsKqqRlWAYBkOmO7enFFuLCZoDFRU6X1BZ4uWYKwXhWp50VVBbt71DZQqqNI
	zkgfXeRGRA+BOC+Y4VE6BGpq5035kawe0bemfcVpeNBIjfwAlNwNL/Ip2JrYpxaVI6pWQpN4iIO
	T2jEORCIMEGCc7wwbSWTC5Jn+xjrQA/RjhGDKj0n7kjLEpQU8WyMRjxUqSbsJzIyLaXKs5q6Sm7
	S4m6Ve6ei53uJgEtUCokAGuJjZ1vszmv4R0w4etL2AbJd34Wf1/i0XbpZXrVZxBCrhltz6F8IuJ
	7y69CsPIaeQvCDtHO1Fom6asj35CLA7bny+4TugcD6ITT2+eh5uh36Sug++xV6/BaneTQP56E6R
	5L63w2Vy+CmGdOs5rhEzOSz71ZLWI7cMcIsQXQu5aS4fwDXAvlltQGhDiVz3HuMdO7PgiwRIFau
	4NETnEwUVdQ7F7JdC8v/mVScyCZxKANIF9t3mK1kubjuv9+mf+Q9aaakh1aqoowkHN7FFOioooc
	odtlfvJSaI4MpyEHCQMqmuZ9X3iJ2sfP4VHrOwQQPOaJtigOMPeREDYunXzY0nWcFxwTzRBd7Xh
	BmK99YZhj4rntUU9K9utvsFNJG/jrZDr4plBa+7Q=
X-Received: by 2002:a05:6820:c746:b0:71a:eb63:f39e with SMTP id 006d021491bc7-73ac69620dfmr19248806eaf.62.1798743627901;
        Thu, 31 Dec 2026 11:00:27 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 0/2] userns: don't ask LSMs for CAP_SETFCAP on creation
Date: Thu, 31 Dec 2026 13:00:21 -0600
Message-ID: <20261231190023.147890-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 2397c70f7645, which is new in 7.5, SELinux and AppArmor
policies that allow creating user namespaces can still stop them from
mapping uid 0. In Fedora, the lightdm login screen is gone because of it.

v3:
- Revert the two commits, as suggested by Paul, instead of skipping the
  check in SELinux and AppArmor.
v2: https://lore.kernel.org/all/20261230130025.11225-1-danishkhateeb03@gmail.com/
v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/

Mickaël: this means that denying CAP_SETFCAP with Landlock no longer stops
a task from mapping uid 0 in a namespace it creates.

2397c70f7645 is marked for stable, but no stable tree has it yet.

Danish Khateeb (2):
  Revert "userns: security: Inform LSMs of capability check during
    userns creation"
  Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid
    0"

 include/linux/security.h       | 2 --
 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 9 +--------
 3 files changed, 3 insertions(+), 13 deletions(-)


base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
-- 
2.56.1

