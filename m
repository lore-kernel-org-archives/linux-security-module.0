Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959318;
	b=ZvZYT3n8ZUWCGSeHPscCF9SDQowNna6X0Won5pzCAP9PgiBZaO8wg3beZ5cYkQo9C1mU
	 QP+HyJjDfSFMzojqw/Qb5wZg8rb0/47TFPT/+4q0w+PwhFWSHviMzIgAf2Sdpa24h4j/9
	 0iexYOuAR9CRorX5FM8BcMAWodld17dLcZ4SKQibQINHSJjJVeWm9bGfJwWni8Wpwxk+1
	 Sj1ruhMrAW4L0GIENafFlz4IENWJCi/6MJeh2br149BH+tol7sIQgZg1LA/lqPiV2eXp6
	 dGDj5o04m+knrIsvGvJnPyddUQaZ1ir+fQ12j0IZEs2OtjAoIDXnZHqMtuJo/ubFFkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
	b=teyOthkEO9paL2M9TlorPi8PLdpPa+JJXhnFViewRfHCwtFaL/D0vVaJY9nFSxZIjB1H
	 P2nT+i9/7pRdlmOqHqFTZkUhX4LooYZE4Ek3J1Liw9K/0fUXZ4r/k7hCkziLMGyQba66m
	 gchDOjyVZtl4SgstJn64qFTWJkYMfBJ0s52IRcWusIuFkWWI0IrjJ54lxgrwGtAVgeAGF
	 IQoQueOh2jgQFKzjEJaY3Eyjgqz3WmyDXw17MZGBN47/Q2xHEkqjlwAH0k9wXhedoPEtI
	 YJetalH75noaSDdaribaYOrrD8h/qHuxM+oMtbHPQvWDCw/xVf7rg+hgVyP1h5dLIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXov8sxH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33FE606A333
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 17:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXov8sxH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7890875e9.1
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 09:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959316; x=1798564116; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
        b=GXov8sxHUImM3n8TZFVagFQCudUr82bEH3v9R8siGHTPzcFeFx9AJ9CuQrkctIgiTJ
         qIfAEFwHZClSDQohTwiLdIeQxc4uHHrq0omYjWH894/2nvaXg5VFOeKJ8g9EUw4jK4Vk
         0aBTDSd7+lifD4NEBIgizLEgav3qnBDn3xvo3AIe03DJ34cdOVzkA72BPkZJL4dVUOHt
         1BceIQSyIY+dokWSPnwxE5uA9NY2/nErv6drnk/REGBZnEKiPMgnECU1Klt7/iO7WVDw
         HoqgRyxlcz5ASrsaVvPdvmSb5wfahA3iXwE4tRN84jxIpRyCYtyovkECtH75n6WmwTm/
         CGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959316; x=1798564116;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fgulhRmH7Sh1LAs4xxEUp2dJDmY+yO8LSWRQcPwXejI=;
        b=UbRP4EzJ0i6A2JeaIe11XDDoR/eEpWpwzIVN8qyxG5Css71H+HMYxm3VhloAiTf8fg
         jOmyxkw5msOh7weazg31kbws56b8+KAZkBJi3T47+SWpQEoPjutelznGp90fOiHR+0tl
         GW1fTLg22GtmKsy/H2PX6iMdt1djD7+eHNX+NtTolvDcXp2GUHCO9mY3NrQZlom9217x
         XYu/ikbm0gPpDtdBsX3FKk1vAePVBDK1czv80w03xzs0bSgT6kkLrCpgzm2DoEXR+MGd
         dXmgEdWW4uIRox/XQ1eMyA7cZE6dRxY3Qt/ZfIC4QgrSuaQ+MIT8wgIbywXhmkjVhvvp
         yrnQ==
X-Forwarded-Encrypted: i=1; AL+hErEAXwmOVltiS28LzMiWiYLPRMf3NHieDAOZxkOQd7jScYL3d3mO0cNSlzApQ9RbRkX54h97Vf/248LvIzg+9vRGYtxE70E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI2N+G4ejzSs/A0NO9gHAtwK+8A25zsWyyDAKj0QQ7G7wqYXuw
	whzHA8CtLo43GR+CMjbbb42BDjpPPdKw4u3TTHQfTolNE6LiY1t8jm3l
X-Gm-Gg: AZFdTZd/xKJWpF7Z6684bywJqvt/z0er7gkW318rJJ8ZRxVn00FoPZ3hGu84jwwCXxv
	EdBoprzlPKI3nPREkr6VJMIGu8a1DBdHON2vk6G4HttNPiHhiqGparbBYE2e2WEYvUAI/PRjTFF
	H07PBh7oKO95QzbcP0QyPzYAjGJCe0ZXu1abYxhJZ82rd5NuTddlT6u+9SS5GU/GvnF4PgOq5Lh
	Wa5vSlfD9cAiS/tmMhxxMdI1knF7b/8Jh3gZ+tA2fBjRhHY2SaZD5CbE05PtGXyM5aST/EPbyio
	0BHlUoIptBb+7nxTnxwmGymlceOi5YGjHCDNr0rtTmO+0esVDS+EcEHQA6dqdgvlWbskHoSAlu4
	pTzX/bR/IFzavyUtxS37nLCqzZxqfTUzUWrnHFLG1V/SyfAEH/MXXxkpJTwuATUtWcGN84+h+7D
	S3PAmkx3d+K8wAuhMxquADPF20NuLrZAWQ9gdlKhLZ3skQDKScYvyg0m7eKUfnSnlPWnHdUd2tC
	GJ5GPdZiIc/0ibXIOjL4pOmAYdEslyJodEAXtxO4CdNfCfM9IwTjTrqv6JvTBp5mhhZ/Rl+gvxA
	8P/Jxk0CBLEKcZoMASFcaAoAudg995uOyeUqk2G/PP6yFfQ/t+Yrip/G3DQ2tyIEonhOSZZG+rc
	=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr54170025e9.24.1797959315783;
        Tue, 22 Dec 2026 09:08:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21385087f8f.19.2026.12.22.09.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:08:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:08:30 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
Message-ID: <20261222.00f1859034a1@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
 <20261204.do2Xi4yee5ah@digikod.net>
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
In-Reply-To: <20261204.do2Xi4yee5ah@digikod.net>

On Fri, Dec 04, 2026 at 06:08:04PM +0100, Mickaël Salaün wrote:
> Could you also check that waitpid() returned the child PID before
> looking at status? In cred_transfer and several FS and network tests,
> the wait check is still an EXPECT. If the wait fails, WIFEXITED() can
> read an uninitialized or stale status. Retry the wait on EINTR where
> needed.

Done, added ASSERT check.

I left the EINTR retry out for now, that seems like it would convolute
the code?  EINTR can technically happen on a lot of other syscalls as
well here, and we don't usually have signals sent to the parent that
would cause it I think?  (I've never seen failures due to it in the
tests?)

–Günther
