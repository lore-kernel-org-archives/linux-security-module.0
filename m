Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755650;
	b=gqaowkYL0GL14Wl8MgFWgXoIbW0A1ZXLO92cnmeYUGZQN/wtM3Fq8lNBaTgI9jgr6nIA
	 VpJYz1HM3mvJTKX/E9VTwb3IuddBozVPXNR5t+pmMVeIlDNU+V3N3yh6+Txp7RCenW4np
	 307OWKAyMewBd+/cscMMs2+Z+n/90LOiFiiOnxHShl+r3whrT+MCF0r9MzB1f8ErAPedq
	 HHhImKxUxFMo8UYYgwACqfrmiYpqU9G3ajfmVjCFjrSDNNLKVRbaFAdjCjR9vz/4ZBugN
	 qpWG77+PRg5vpuYfLQNw1tBT+7gRDIFayuGk8XI/PgoDx4C/hYBvleucNao3fgHV7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
	b=fjchj5yRF2OPUKDk6eUI4L975n3qgrUnA9pRld0Cxhi+aAkflSkwYKwkJ/mEABDyqoX6
	 uM3lpV6SgVKQ9t/qy7dmaJ3LdPFAzdU/4YVrQsByd0Piw+fnmQ0qMdcuNCw9VaXwZz3/U
	 SBi8MVX7WCx0Aa6r0ujRJmaAhG8h6fZkYgV147X5/B7LUH0J/FOLj2YFbgmG60Jt3GRfD
	 zHQbTjfvOZw+fLMK7+0CxRxq3m9UaBVA0j1IxeklIm2SOCXkbc7/mYTnpwVfJypl73FBD
	 sbtM20So28AXJlWkVHfWX6Igs4m5o/LmgjFAMROARtjYvi6LXaTb8v3pdWC8FKFlpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ozl5Wchl;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE80606A31F
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 22:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ozl5Wchl
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6e560e00a86so5092717eaf.1
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 14:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798755649; x=1799360449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=Ozl5WchldCR3F50Q65qzMQA+jc9EBlKOymM1ovlmFEJTLc3+ilHP26VDZsoXT+EFem
         xAYs1365SoZSaAj0RHXtZpgnPLSE0O9yKlVPuDZr9ugz/IEsNoE+ASGuyrG3x0jHH5In
         PCX2RAMak22Y2UYR/HmYTgkTq93ZOWCxo4VGW1k4hbQYe3vtk4r9V9gRaUhvGyYBOTGu
         g87X/bqNQ1vI6FjwwYNxGd7/oR9grNZ6G9Lb27GxLBY2elzYlQ+MVs7kHQmMiYxSS1Qm
         j8EhOkTBHVLz1saC7J3fRVEUQYfDWwA8qHlYRJHX7z3XHL9C8GIDAIpJtUkc+RsI4KeE
         DIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798755649; x=1799360449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=TH2/DfpioF7HAy7MULa+2vucypYgobdcKd1VddyoTrOum/R9ZF/CNZdBfngnXY86Hr
         niXliNYJGSkfogX4aurg/6PZtjpmSEeBjqdK1XC8oA3Gfq+Zst6ftemKf7/QMGXu6mSM
         gAppdlvSdOuh6u/7bDuSOhzsdDcFltKGcn1jPKKPlEbEOd7MJxj/JiGeXs9LOLPcyoc0
         VQWSbI4o24OUtmnmSN3NzyY4WaCrReq5/BzRDaUSkTFIfnk7KZanYDKU3RZmRG3ezJgM
         qGK5TeCtcG0oB0nZgPpQujikG3hNlTmPLvS8WrLAApYnUBcJVVLRh+MsrGHRKR+JvSN5
         GraA==
X-Forwarded-Encrypted: i=1; AL+hErFpItHZtI78FlvThctdGCDgLX18hZ8Dg5739Ksz4MOxvvcgsvasglTOU+BQEqIBocXIh1Z3nDeyPzhOH9iW0sF2Rv1qoD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs3juwAmjSBHRCzUkMDrmUL0TZ+uQ9EZTktRt9U0I8nx5l4JIw
	eBtaDNaTv3ojsly1WXOXYUCce+eUGpzmtD0XNJSZhflcckarYQU9DKLe
X-Gm-Gg: AZFdTZcELoWfn6q2QAyXbX1qS5BZJ3n206NW6KfHQY4strOgPBEg8fJvQ9EB6r0B/b8
	O5D+KRFa+wSdxnWZLQE3GOkOkCz4lDBojmZiy88BQT8gwF3aAY/RLOMvndMfDkq8MySrAQpN29d
	fHfyqR5dGPYUiJFCLS+qmQgN4vRcbgV3DkKQctXWj7xL46QDUBmxjzJH+MXO/r+xoasfx9fDUXE
	mF2ReOAip4YwQ9RbFQNsNufSiXQ8VITRKro3o8bhCVcfb6DWk92VgVJUmwA82Wb5T9Cjxdoqn1H
	QNNnxTAkgk1meRm7L6Y2zxIlgNQCseWgGOzV7GnBeDL2Y9nz+/GzMnd94OzDi7VHfN1tkBq6hre
	gwh6e242AHYdkDJP5MOSNl3i3I9ZGc+jOKZ9htDL6mczyb+6VfUB8HUfMZM3mkGe9KsFUXlLFb7
	SnWAsF7hXEiqUmUwUQbjw/bU7TNRjwea73l09IS3XqDPjbDs1k4F78gEjw8jtw/A7YOrOYDutbW
	c/1nrLjtGkmpU026ypZ9sWmYOnuG2vOdbWcYpY8X47w6H1M7+CBcVLDP2zBIHwX16d0sO4ZJZMe
	XABjVCVVGAvUHy6L/YvN9zukZ0MflIYhgfxS0wdojTj6CsMwSnnNOCWyc7TsXlexL8rDUgINyTT
	vIbTxHm9qqrux0w4Axg==
X-Received: by 2002:a05:6820:61d:b0:726:f21d:d2fd with SMTP id 006d021491bc7-73ac49a2620mr23786890eaf.19.1798755648935;
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm37097685a34.17.2026.12.31.14.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E . Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr . David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Thu, 31 Dec 2026 16:20:45 -0600
Message-ID: <20261231222045.157917-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azbI4ydIgHV3WwhX@hallyn.com>
References: <azbI4ydIgHV3WwhX@hallyn.com>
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

On Thu, Dec 31, 2026 at 03:28:03PM -0600, Serge E. Hallyn wrote:
> I'm curious, what is the goal of this mapping?  Is there a reason why it
> can't use a different uid than 0 for the nested mapping out uid?

It's only there to mount devpts, which needed uid 0 mapped before v4.9.
bwrap --dev still works here without it, so no new API is needed. That uid 0
is just the user's own uid on the host, not host root.

Existing bwrap versions still do this, so the revert is needed either way.

Thanks,
Danish
