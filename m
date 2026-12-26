Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254892;
	b=k5kku4uh88AfksNWDB+Z9ry8+qDJ5XI1/LwJHGkCEBwXUaIwYZckQbQeJjtAP7xSqSDm
	 7Q2UChqUB5MH7tDcWJXng7t/Oq/B5JI2o6moCbIcZjKB7i+rjKdeFBR9oEhSKHpiMkG4C
	 3bpbfNAa/Z5C4iIor7YnrXdeUyk3ihRHQfoq0MqhR6CLDRWxVyEJ0LpwvyqfRu5B5Dd1A
	 Vt8Hpc1DJhHplzO2pvqCy66tMFGy6X0RLcLrs+Ev611L1P24Vplw9JmU6Nv19Fg4uxHec
	 GO7U+DTf8bwcGIBARjJ2mDg7oWZ3hX7UZlNa+H7CqOzXClgn6CVRUuQ5dLNXikITeAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
	b=0yM5NWOembkmLkdwOIWgF4xGzs8uarj6c0SSLcJUBJDNxG0WZB3R2xNOqOCZNLrn3Ijf
	 uvLO3eypkOli/UQWlqH8YNfuP8suH8bhkbfik+kupGjdR9EP9DoQ1++vj1frvfelpLUGA
	 oXf1SWt6eLk1Pk48r4mS6Gi0KE4wDPMG8mrqXTPWmitfCGPqjRnSF3+OSOSqCoKuu+53W
	 9olZYZHDHrGtcr4OFOBZXz2ATrdFXRWqO8HI3tV0AFDBogWM2WTNd/w2W+uObIULBrzTZ
	 wYSB8sQo8IoSnS3n9A8TbcDLy7ezRrOkXJg5KifcRQoG3PeUXHJnV7R5A4Vd9X7Sl/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHlLD6q;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38868606A32C
	for <linux-security-module@vger.kernel.org>; Sat, 26 Dec 2026 03:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38868606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHlLD6q
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a86637fso20112655ad.1
        for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 19:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254891; x=1798859691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=uNHlLD6qMJyNo+u5VCajsybNKZI9BuPypB2ybuq0Cwf7tdlJGWFrIki85P/fu7NSm6
         SodBNM4XP31VHJZSK/MrB+Lxhd7rloJ7iwMwEisQiItXq+AYpQ2DKJuW2+sJN96urMXw
         bBF+5hxcQq3ZZwTQhBmIcIWGgqIITBOZwcuFWriX6OiYREFjBWv6gIVA8XsfTX33l1GZ
         V3jXxp+4zyKiGVTZOOsteuBeNKTJW5Ae6mEhqm6lfsCQmkB/PrYBKT9LnL2lTWa3yzaw
         9iquR8dnSIk+hKsBE/aoNEdTMVPdjMnfNJ2ZMXPka6UWh4bCvrY1dbGy4RFdkNErJKo/
         z5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254891; x=1798859691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUVriGP++Y4AZm44SPepjcombGHwz1t2eeiWdpebgwo=;
        b=Wo7Ps83yv6ZiOVnKiT5lTY3Yw2/+mKScZZlJh4/GVN3X2yP7IjPIgo2IrPSZIZGuRP
         G3bO7DnsTzOYqdj01otzmEk2KEkwqu4YKABJH4w8aGMd18X1MfTwwlPIIRZ6CQE1ipEu
         DWkurDsGEcl/wOHqWh66LAm17I0/RFzkPEyVpNLLBm/4JoZG3YNAbM2f6FfaKFneFPUp
         oiVdp+S6621viaqoMZEiqBjdcC6h9Rdods4xEABYvm7CvQsh9J5zqXpQFqj1F2KNNkiD
         PB5uRbc3ouItZbgnO8seLX1t272IxXBM5mxlWzxmxYSB2QpN3F3l2rZiD5A4LvVQnLdk
         NKLg==
X-Forwarded-Encrypted: i=1; AL+hErEd2wi2bWIo52VS/H7L3P/FBFquh8gWGyLSon9ziyj+UdbZFIJ8zNIUBf6huh1BmIHDJTlzIFc68rCSKuhYxp2RMSpRHrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY95NPot1IseN9prRFQX33d7vz6TyquyR6LM6Q5WrPcRLZHYqC
	dP8U9jsyLvHH7bW+wm0YaI9D8XhKe5LxfUn5uyxgq6Uxknb1uaqKcSaRjpxKk5oyh4g=
X-Gm-Gg: AZFdTZdTqdpRzg5XN7oOPFA8CH2AHT5IVp8XD9QWtkMfOFpTJnGRN5gPHAxsl/ATEZU
	5NpQs7N4A0Tv/BF0Dw8Nta3a8ybVwKvyv4COwWrCUjngHMv1TFeOYwg5qkqGS1P5bw0zpcYrwN5
	uTYzoD9z9ha7sD92oS0cQM3UZ1udDEYYqB3IfXWuyAzZFmWWeVUd4meQ716jYArhGoc1MtxdPdT
	gzq9kpYu4kiYaCkOavjC8WMk49OgNTuQ3H4AZFqUT+FyubdZ1o3dVOkzWJ3ZEJBiACuyNG83PIQ
	8uDzQjlEBuKJRTyKnD1x0Si0tvld1JchC47PUOxV/v7W8O4tlqRa95xCjyXtxoMK9AThp3mWN0G
	t7qXBts31MA5/6QFGlj9LeuSXhrsKWesX2jY6wEHdlU2Dny+yzU4YmSv2ehzVi3Z0htoqtARmQN
	sXCpTUB8Z9DQZNYqYEAP6LllEGpgGpyQmj4mcSkE3RQ8r8ZsBGqsVBk31SasvKPwXO48ix0QXu/
	QyEfxSKGRvovviVLXn1vrqa1sHGR3gZ7tdEPNVe6lpdOwcOIRF3DPZXh3ObDpc+kcxSWCTObIal
	gjUUL7YvdxAQt3gx6FKL5Uh+9JodpeLob/T+ZpRR7y7rfOLiAd2YQL1o2wysdSe4I/7T4clLh5R
	bwz9104vuFg94
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr99442755ad.13.1798254891447;
        Fri, 25 Dec 2026 19:14:51 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm62993875ad.71.2026.12.25.19.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:50 -0800 (PST)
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
Date: Sat, 26 Dec 2026 08:44:40 +0530
Message-ID: <20261226031440.23761-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <ay6fx9dg6zbMnvzT@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com> <ay6fx9dg6zbMnvzT@hallyn.com>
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

On Fri, 25 Dec 2026 10:54:31 -0600, Serge E. Hallyn wrote:
> > > Can skipping cred_has_capability() when ns == &init_user_ns let a confined
> > > root process bypass an SELinux capability setfcap denial?
[...]
> Yeah see this is weird.  The CAP_OPT_USERNS_CREATE is in the wrong place,
> isn't it?  It is not actually gating the namespace creation.  It's only being used
> to check parent_could_setfcap.  That check should NOT have CAP_OPT_USERNS_CREATE.

The bot is right, so v2 will only skip the check if the parent isn't
init_user_ns. The Fedora login screen still works with that.

But SELinux needs the flag to tell this check from a normal CAP_SETFCAP
one. Would you do it differently?

Danish
