Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166585;
	b=W/C/DfQ0dbC+DQ1FRfVcfeFej+fRE3743nLiZP9WZQ26rs3GgDd1KmLu3DwlBMC6+wE0
	 3YrniIyeVakwslozEDjcGznqh1BI153TJGNDDNOzwQbM1r2DxwvsU2jp/33HOHC5biELj
	 BeoJ+gQoXmoToVpDXddKZ9S9lw89vQopUcGETiUvogS2MlKxssg8mm2GsIlvdKE9dqnam
	 swj2kCimWM5YHO/AiVFXMxrOLuU0f9s+CE9oEc7J8c2cK1tOmWW9CRA5A7grYyoK1Cb6Z
	 wC4aEaP/rC/iOBf4Qhd8C2jVfpTfPpxnIu7/7vGhQWJv2XqvJSQ/qofg7kbofnflpHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
	b=EYi+I1fw61J85GsjHsy96/OD91+xTyeWKHljK57VhuSXZs/MqoUses3ts+galBHmrIRX
	 RBMgsZAlwFPZCytj6P2Eo71zUiZZuANieUf+bNuiDXd7s8QWDR7Qqs+nCIWJ2ypjI3WSn
	 sXzjTbsgxh+Te1vjGOSdNHUKjjpRM0KSrsk7J93ph9doKxMu3yEQpRKL9Z4VkR0ggbsKL
	 wrwkd8nIinBT2jpJ8ieAKy8rSbQdiHOFwtYqaytvKMx1S7vrFYg1nYRRV1RQjDOsVpl8Z
	 8QSIVANay9kJb1q3qkbgH0qt30jKxLfScgUuRvN+905aKYA68EPQpLEl8u88VJG3Xuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldk5SFWi;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B08606A31A
	for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 02:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldk5SFWi
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1875853a12.0
        for <linux-security-module@vger.kernel.org>; Thu, 24 Dec 2026 18:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166584; x=1798771384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
        b=ldk5SFWiVznSRlFGiSa6qRKeqKF2fvycgGtH9pT2E4otcwRHzoTXCdcIfjyAwUX886
         cz4rcr3s0OJUW63wUt0yDMVuNnAao7IFMp4veDEUK0Qd0k+rPxoBeou/WL6gTHYStKtt
         YIIKlVEmBWg6J/Ef/lo2TGDFBzskyzu/kAFJuoujQZLK+omXVEo1L+x0XNmkIvPhjksV
         MUBDM98dFVn93Btqfi4Cvxyu6zZC7fyG/1MkmdIJzDOhi5ajfklKGHkM0lfsZJjFww7D
         sgo3ZpD8Lnj3wIQZFQvDEzPgB1XyhAlcr1Gf62Xh4s84iktCOgEoJnvYN5ZT8PVy/N+X
         LVgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166584; x=1798771384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cAWbMb1iE4QrqiZsJ0kaAPbO9cEyktzgSE08//QA1Ws=;
        b=nZcILgHuIowsUacJjiL1SXTtMncrF5j1c5GQsVgvN6c197FebfrvrKo6WWJijBvIpl
         fRuuXGd3KEyvSf+3Rw8KmfHAc7lEQF2itmMXXE+G4+WscSi6n9ciOhlUeAk6ZyC25gp5
         7+wqG9DwhfaCP+m72mFBzvhfoXHcvLed6408lIsrSyHwTROPrkChbfcCmiJHoCFrBEWw
         YkjuLe9YqscMht1+Dg6egNSG+RDMUqpMdu/8DAUeZ0nYmA+XVbOuNo5H9ASS6g+GA/oO
         NnEvXZUu8q7MBL3RfR+JM7qPAgwyeyGKxYDhGtWIF/BrqvjFcq0ee2NTLOnFRUULJYov
         2kYA==
X-Forwarded-Encrypted: i=1; AL+hErH54bGioPcWaVlNIrby5UXHqiRrzGD9TI/N1UGVsr6PBNj1+W+geiXw4VPqmhvysCJ4j6yVybbxumhwT9jh+WhysUy6QzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf/xIzpUJu7iv5xlbYiPv9eqlSMJcKyjE1NfAAIxE4GQVC1RvS
	owxuQLV5qtJwG2vxukbfhd/L+t0fZt9DOj6WgfGP5ZYCgwuq0FCO60bs
X-Gm-Gg: AZFdTZcIEPh0zKexs62PQlu7Krqfwr3QWbK4pshTxovlaUe0fbNTZqyP32busavkvge
	QyRDP95NbFcUfYSd+nhBecMiBuNvmKy4soFlj1ZUKuk7VEeIM4/eAcjJkXwHov56ptrAGzrcc3s
	kyqtX2qNbCQlMjBmY1+Y7TR5QsbPCLTe+OyxQDfhMRBd4pOOBp8zf2dSdYL5DHMZcdJ9ONPwaYh
	VVLDR6L3cKy52igzXsFQg4wGtwx7i8d9ZGrUenHoMGRhABev2lkxo5LQbbBD/xUtyuSN6HgyP5k
	1U4Li1rVrt/1yCUxqoIqvF4xSwzpucKC7PWt16ar3OoryytUYW2JOV1Lptvg5oCjpKgTFXm/qYQ
	POm19aOeOhJtAXScoi7EQ/BKhIUa1+bGSGaoYGksRi3+sWQBzNoH1FPqxAG0YC5F8xu/Zdw5Mrt
	DlIhqpe8MQqSueLAinBLxMb0W2Dgyl0KF7i8EIXMh1Qtxmjei3tlgjePDLZYB9UMIeAp1g7prW/
	O4lGV75LhjbISm8bMLnud9NmYpydBkGqovei43SuFx6RtyL8cOB3ajIX41/lr9CLnE8qy70wKFC
	fbkceQM6JtD/fP7E5OrIh4kb+XqWlzRZgz9+DrxmtoZPNxX52pQy4tx5LHOF5uNx36CKw6b7B5J
	xpMAS51qxmYKDRQ==
X-Received: by 2002:a05:6a20:10ca:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-430dca37a96mr9982604637.12.1798166584455;
        Thu, 24 Dec 2026 18:43:04 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:03 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:53 +0530
Message-ID: <20261225024254.88465-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Existing policies never had to allow that.  In Fedora, xdm_t can create
user namespaces and has cap_userns { sys_admin }, but not setfcap, so
bubblewrap fails there:

  bwrap: setting up uid map: Operation not permitted

"bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
uid 0 back to the user in a second one.  It has all capabilities in the
first one, so this used to work.  GTK loads images in such a sandbox, so
lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
audited, so nothing is logged either.

Skip it.  Policies still control the creation of user namespaces with
user_namespace { create }.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Checking cap_raised() first, as suggested in the report's thread, doesn't
    help because bwrap does have CAP_SETFCAP in the first namespace.
    
    Reverting 2397c70f7645 would fix this too, but then a task that Landlock
    denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
    that is still refused.
    
    2397c70f7645 is marked for stable. If it gets backported, it needs this
    series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
    
    Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
    a79543c10b20, with KASAN and lockdep:
    
                                      before    after
      lightdm login screen            missing   shown
      in xdm_t:
        bwrap --unshare-all           ok        ok
        bwrap --unshare-all --dev     EPERM     ok
        unshare -r unshare -r         EPERM     ok
    
    The namespaces setfcap_test selftest passes, and the results of Landlock's
    cap_test are the same before and after. I didn't look into the HDMI audio
    problem from the report.
    
    An LLM was used to help with this patch.

 security/selinux/hooks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 54bec0ff7680..31315f7e5e92 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
 static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
 			   int cap, unsigned int opts)
 {
+	/* Policies that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

