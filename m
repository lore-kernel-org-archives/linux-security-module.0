Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895313;
	b=ROC4oZ6WIm+Sz9JwNTs9Vm7rHj7UJj/yoIUqyhhSJFNU5XnFnBuHVsFwyrwmytUC7Mry
	 QOetIvVtBsxVWWeo0TsFa0VBs/vck174STGo9jbbtJaJeeHP5Psy2bq8MIh7dazLBZIxY
	 QsAOLDImJgBI67/pba1+jEMETqt6NEgKQv9stxkJLUlONF/qPEyox6jxcjFivJDi3xE0g
	 o9jJCj46zHqfKxCAI9Ji0nbMHHQUCL4Td7kMG3XVTkc8VCJa29Y5eoTqI18diCtNo8H9F
	 0rbP3z9t1y0Jasa9yO05uWk4w3vOtJEaWFXmYczL2MUGB+VC34L8wpUkhGRcwvKWY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
	b=pCmdAQYVpyCWeqmTb/i34tjOumltYTEMo+qK+RHVAASuvFJBfYsnql1cfe042KC5rFDU
	 ON43QMW6xKLpsq2qGXJumOYLoxuc1z0a1cHwUsssr1BwQolTwX3D7iLN49aOjrZi6YxVn
	 i6bDkKzE9yWn15CMEubzFRSJbVjSfPeiypjkSb1JmtegYrTq3lUyvfYhoIK8nIWvghPAs
	 uufcKsx+On5XSPcwDqBL/eFD2MFMeJtuDN0XAAoS9Rg20/1dTiApigfFib0hLGjM63+Sm
	 SlyWlICAOxJlVsopX7Y0yM0C6WDvxUYZLp04JTgtzO1ACmyKxXHcYIdtMpt2GsAb/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tvzBFdq;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE25606A686
	for <linux-security-module@vger.kernel.org>; Sat,  2 Jan 2027 13:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE25606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tvzBFdq
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-865be8e64d5so6070817a34.0
        for <linux-security-module@vger.kernel.org>; Sat, 02 Jan 2027 05:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895312; x=1799500112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
        b=0tvzBFdqayyp/qtRshGXyXFaidMUczCg0VyQzcCsvAKQ0axK/jeotxLspYiTdJHf1i
         DdTJmuoub2LkVtrlroK3NhwHRCLWLZbuCT3LxPbcjleoqLg83uLpSlYKhwG3m2yzEskY
         +jKj1StIq0VRqbKHYbBeilZOjp7agU7gSjm8Po6miozweAz6+hwECXvWSayUsG2CN9Op
         TUUAeJaZQlwl8xz4SBgKczDqZHyrN27fPWP6Qh6CJPdlLQt73kX78RtF6jvSrZA2QxM9
         pFNiqwUj8fWQZPkpWWGRKj8RFXMlpOK+bFVn5jTlM/SM9oyGmQaVLO/wp0yt3DCxaRnr
         0hjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895312; x=1799500112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
        b=MIzKiFeDiPuhylb4jOIVkxfcDJ8ryJ+1k53VDwB4OPv0FSZH3tIwOLB+3DxJsCGNAH
         d3mz1luZ4jOnkNcJVF3WnXHqBhcEixf6yiBnoL5RJRYt6PxldVh/8im0sn/NCUDxqevZ
         pg3KK/nTJUdgA0YZI7oPVQ9egODaK8qna0f/LJ0rwhhtrFhEooSF3qzgb5LL/iaiCHE8
         mNzgKdvlR1IC5I2ZC2SmHobbmxQXfFlmcS6G3JiR/cIOK6nVxYqzxCvpDP7CV07HKC2R
         wR4mjUgAYnqiOTACjobwbP9+fJD9/tKSfsBHqjZ4sYHwHUR6T9YpHgWd+8crzhSm1Zwq
         eVAw==
X-Forwarded-Encrypted: i=1; AL+hErE+dar44j2hMf3WWzy4LK+0mLmcCyGHSIkQdEXl/QaOWeGId7cycvcR4qGQ4XPMymI18iSJxBbhFW1LwHqdK3vV2r5ScZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBZkvWLvFYugKRglaKSzVefR/3VbWcdcgxpgMSamAqabO9Uegp
	w1ZsogaCZXrgkqwixJtz2UFfL6r8icQ9Jb0cCuPYcvElrlGReCGcledh
X-Gm-Gg: AZFdTZcDQwZLAcsszk01lRB15QRfNbOpnj6KHbAEI0CXYGAdX9Yp4FRvCdDBvRxdof1
	mJgeqG59344lxy1MJOtdUPHsXg/34+sde5KHZBr99wQcCyrsrNQisqTB0De7VS/qD3hPYgN3t1M
	e2kSGB4XgnGX9UaOXe62IIvNQFugBMuJcIi1VpzqqRXFJuzMVCuA9d8u1jf7ZIV377SotJLaZep
	gjKoXSdvpmntKvPIuNz4QjHF2WwFekFedIyqspdePd6W1E1OPfzSCEjApHxbunrcz68ldoAKxfw
	T0qTSpdK9NCsW4Ao9LDmtexdgFZJDuT3KU9to5an3KbKmk+0A9QLm3Ksqie81zt1DnyjfBsRAOM
	oxV9Vq/x0FKy/f9xyrVI+nOA/ELglMzccYdIoNnl0AP1Xhbu7cN/PBn1GeyJdGRgVP0Pi4JtqjE
	MRhGqIJtB3Dg/3Ar4p+pmzi2LTEM1N9NtGcGeF8kbr01fy8YovlecG5Qsn2zVK2RmcI8WV8fuRY
	V3tu2oFy5UMCh2W9DM6PvVAfLZpFhQBxILhSaYqJ3xFECvcTj5ENSMqmAezKzZ8/FtndznErUFD
	m3kevkxnAYFR6VaILq6Ea92ojdsQ9Hx9mprRIIvY4s9FA1nBbrQD1J0Sxsz5FB39hYADn11gROR
	5J3ks9thXKutR9UZe
X-Received: by 2002:a05:6820:4d04:b0:769:1328:bcb0 with SMTP id 006d021491bc7-7691328c710mr1849858eaf.9.1798895312294;
        Sat, 02 Jan 2027 05:08:32 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-75b53e7e1ccsm9429765eaf.14.2027.01.02.05.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:08:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Sat,  2 Jan 2027 07:08:28 -0600
Message-ID: <20270102130828.11726-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azhkhN1K9lxKNysL@hallyn.com>
References: <azhkhN1K9lxKNysL@hallyn.com>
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

On Fri, Jan 01, 2027 at 08:44:20PM -0600, Serge E. Hallyn wrote:
> Did you say 4.9?  As in v4.9, Oct 6 2016?  Is that actually the latest
> kernel under which bwrap needs to map uid 0?

Yes, v4.8 was the last one that needed it.

> But this will only be a problem for bwrap being executed in a domain which
> denies cap_setfcap, like xdm_t.  (right?)

Yes. In Fedora 45, that's 7 of the 114 domains that can create user
namespaces.

> And if you map host uid 0 into a new user namespace, where you get
> cap_setfcap, then you regain that capability.

Not if an LSM denies it, because cap_convert_nscap() asks the LSM again. With
the revert, tasks that SELinux, AppArmor or Landlock deny CAP_SETFCAP can map
uid 0, but still can't write file capabilities there. Tasks that don't have
CAP_SETFCAP at all still can't map it.

Thanks,
Danish
