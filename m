Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938631;
	b=bjLNXd0AV+kdZ/x8G8u/BLB6pPl+OB86jIC7lBihofL6mtkINW3BhvWKzfjKEfLXQ1Kb
	 nvJZcFWCxNxZr2AdnH66Lo0Kslk2rFwJn52IwqpD8XppSkSHro2877Pxw8+OWTpv3YCkd
	 TL89LkGWJGN3gt8XXeMOSt17PLM+pBdT2Sl4kve34Xwh4lfwgkk22xl6G838ngTDaN6ih
	 ITHZ8F3mZoLe9xu2/AuTnRRrChhvjoajmE9FmfET8/+2TILfbYXF+Sbtdc35iOiMojkgS
	 GdoKpztgyE7XlCQv3qM2LLeX9rTAqbymLW690Dg/BslBHFSdPYyuC/n3aLarWOd49Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=ezXiBb3SuwLlgIJR9wwdUuNDWCDAxGKvsPndVu/Adts=;
	b=yGmlJtSR4RvEmj99gC9lHIGW0QPhXzZYf1OA9OZy3RmIepyS4tIVZTuFZrsshN2Kl1WV
	 Ds4HmK3o5LojQ6S8YD/H40l4LNqTLPjOWrxAAPrmouJeaMAMDIfdFfm6aoW8aGAboYIbB
	 PvZGnbVXW9xeih0QUH5hdwuye2pZeW7fQHidXW4U9GBKjL6JaYjZ4JIO4oxAe5CLWLEGK
	 CprbZkbi6sKkCSpOcUjSq9DNdvdEuMDwuO+VaGbJaRmuZmnaMGaM+c9pGyNduWjatKBkF
	 NE883KP3IxP8Cox+w9S4B2CW8SURG1zwLq8JdJsQqwJTHWvCvts+s08DvkcFZC1W7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=WmNTi5zO;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4870F606A32F
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 21:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4870F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=WmNTi5zO
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e6cf94434so2203031cf.3
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 13:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938630; x=1797543430; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezXiBb3SuwLlgIJR9wwdUuNDWCDAxGKvsPndVu/Adts=;
        b=WmNTi5zODqX6REuEO+/qIx09nemGMIQWYAOYf39mpa+6f+TDh08KpnbP3C0LRfdwHm
         eH/luabrsxhU5r4nCSKVSJ9qnMpEAtQEFhBqqv6aq52uXlVVVScTIixPPKz8tOQcwoJJ
         GnXtmy/mIV9QrbZkNX/QCbYk2jAorl645LD9rE8URzVugIG0+fheu9DM4QSjTXVctNhE
         fu3sb4/umBpB5de/QKMG2VzqojqumQG78k+d1RtFRxJe/edfwXjohn6SnpzN+kZofwdt
         9/2Y1irKEg+m226tsG3vvViU/AUflGU00u7rB6sVBF56QtUOrtrtYED1vCFwuVGe/ODu
         hL+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938630; x=1797543430;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezXiBb3SuwLlgIJR9wwdUuNDWCDAxGKvsPndVu/Adts=;
        b=yjyJYFMSoCUc12zXFpfN2tPF/sm/3savgpHPeUmX5VtFglrWe61KuOhLFdoTC8n6xl
         YHHBJo3sJHK2P+bqQQzGv1zGOQtjOZUhetlbUiOnJYaV1+kPiG8mEai8RyrnrrIPyEZJ
         XA6b5OSUyKdHa+SqJvb0zrsa0dQUdAy+NfZOKygQFvofVKHjgpkOJIzx0oMHCeB7yef3
         kQR7GlaXCQZFxuQnxmZtHukaZxtlIluhCvMf2/xDl646Hn3ycztlcmjKJchFJe7pIUtM
         sLic+nnjjP27Zpu2iwr1VqIM9C0CYU8Fst4yDqEYBQqLA4hpdMddhtgsgT2YvsBP7j8W
         3v2Q==
X-Forwarded-Encrypted: i=1; AL+hErHlt3M9qRLpU+XgGjdWcQKWBpuEcrSZbPI3CV1V/e7wFFuuOaTmREifbzu+l/1hOR8EEmywWCkQk1OvyR7WjaG41gYkNvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MX48a+X6rCdN3YEvFCVm3SdAZBTegGZ4o+S7/t9+up1LShI+h
	3tI3T6l1NMsQfKW4bDsfa/ZWQhloblAncjrq8d9TEtQ27DNfKMGrIMPUUR0hliC7rw==
X-Gm-Gg: AZFdTZfJgZOrVxSh+6skBEOXhlL7fYFSFXgkuUGIeM8xqWLaBJHAZDFpQXsDWb+dfbk
	ug+8ReTO2VVjnkLwqJJvTbvNN6pqEVYWMhqsGkXow1Wm/lHMpY2WwxFjcf3eT8MiLBneO1Z0nih
	duQ9vOGbE0qQopenO2Rg0kmilGgDV5s3n7ngLaS8oo6+Yt4jiEk4WxyACeNiRNcBIXqxM9JjJyS
	aXQvieckO7kL+r2Uz6ojZFJj0AjdIyO4X9MvQl2v1OnfQfA2n11Ac88eQIAFYq3uYQMHUi/jtUa
	R33UPp2kNOvKTPvRPTJekV9DVQXmQJljmDZvsaxGjxSAnsWLvbLYEOBWiRU3rfVAdoB3VvzIdfM
	tBV7RYifySFfjBXB+tBZcEJumEz+smd547/AjXxObHGkoI3WNS+/SY3R6tKWk6id6xbyqjJipmD
	+HfEdLTPxtcpsMJiwxcfVNO695+mnAc8dnKOxM6ZWch6zs+7df/d423BsTAGjc/3Fbojla6iR31
	B0bSyxrR/TQx6lbJ2NjmV+RjMuEw+LH1Fln3BIgTip2JRbq+Ypl5DtHlB9dMLyWU9fFbkZajheN
	nK47a58+IVCXY3XXtm51evRq2sz1dWckmUYv2oJV99q+iOESIp6QK/qflM38bYf7Xd2nAKFIpdt
	wyshfT2I7JdY44shkgd0YLtm4LX2Q8Q==
X-Received: by 2002:a05:622a:50c:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55e991f0d4fmr16128991cf.40.1796938630153;
        Thu, 10 Dec 2026 13:37:10 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761e15sm2877241cf.13.2026.12.10.13.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:09 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:09 -0500
Message-ID: <fdbbbf2a9b39c864fba16a533a775e2b@paul-moore.com>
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
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Ada Smith <adasmithgt@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, James Morris <jmorris@namei.org>, Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 3/6] landlock: Mediate CAP_SETPCAP for inheritable  capabilities
References: <20261118145217.2551053-4-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-4-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> cap_capset() checks CAP_SETPCAP with cap_capable() (through
> cap_inh_is_capped()), which skips the capable hook, so a domain denying
> CAP_SETPCAP cannot prevent adding capabilities outside of the old
> inheritable and permitted sets to the inheritable set.  Without
> no_new_privs (possible when a task with CAP_SYS_ADMIN enforced the
> domain), file inheritable capabilities can then grant permitted
> capabilities on execve().
> 
> Add a Landlock capset hook that checks CAP_SETPCAP against the domain
> under the same condition, as SELinux checks its own setcap permission in
> this hook.
> 
> Cc: Günther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-4-mic@digikod.net
> - Describe the hook's condition from cap_capset()'s point of view in its
>   comment (suggested by Günther Noack).
> - Shorten the commit message.
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-4-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
