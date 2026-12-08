Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764743;
	b=y9iEMkZprNebzTNYtFJGO8U5u3CUnqFeHYDm8E5bIgC9Cz9tWNstT0lLg24qSqaF6GKo
	 Gug7uZ5W3F4MP+NfVw3fyB2KOzhVjNoUashDrjOd6hz8DXLi7C287nRj8fEFi3KkRTip3
	 98P9WqgwR4HCSeSXS7yqZO4aMv2K1bf5Rk636i38Mx4LgpYjbYn44YXaiwspjhSiG14bY
	 +Fc4l1h2PFQPYAQm9nxahnTvnAe7k/wzoT/J6DnLmMkBd2P6DZntb62Qnt1pHduARw0LF
	 Cd4AKDBsgUxWc4sjp1yMK7HTHbOxWh9a4wh/ypGoxydlYhOXUXfbLQ3pCGnZh9ENdEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
	b=IoDnuyOO4m9ink7TA7g6KPaOLgGTbOdS/jdSrEi/zOR69quYlGYMNKfNtXeeyssEG0X5
	 8CdOGI0w7+NPoQ4cydJcorTzf7MLB5bhBN0FtWZyP7zPsgSPDoxJU7iKEfx5r9/MCpuMj
	 C2evpGJc4Jcs07zxNkipy8vIsIIZ0USD8zIROvik9BnowjnAncS5kix5cCIPicusV+LmD
	 cPwWQ1NoGSfDX4RgR1mT/xeHnMKTE4PR6N30MYzo5TSiKJAVYQX/+fMyVZbiLUylvwtxz
	 SuzObuNVE2mpGFb8Ou0fyYggvEqzB+ZpRMAY6VDEa5BDk8vucfdKGZMFJ7IL4qiTLbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=USRxiFOz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E18606A338
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 21:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E18606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=USRxiFOz
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04ad2c46dso1856585ad.2
        for <linux-security-module@vger.kernel.org>; Tue, 08 Dec 2026 13:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796764741; cv=none;
        d=google.com; s=arc-20260327;
        b=Wmr8CmIwPz1dHw2MU+DgZkZzBqGT6rtB0zd/wk3bapdLQ4XF6EWtnVdxjh6gSXasis
         HxdL9aUyzqLTKJuceRrKxP/rZYH5i5/nlnIctFBfDZNF/rfnLinbDZoXBBbfD89GRun8
         x2bvGbvTiANxq3b9G6GGrcshcacDXxVmqUf/1wm5qifNzReq7or9SQTOHpKYbI6HLVHN
         g+dhPcKZ12nxIMIZUcy3jatqnRWXqPD1cuNExtg5Wiy339K3qpSQPBirDSDF107o1XGv
         p//QxJYNd7aQOTRuaEELF449iSTmOFVAbeCUHEyxONG3YcDHls2QuMd9whTwsKRwVm6N
         8sDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        fh=nVLJp/LEvVrIu8k9g/VWR/OdBar6voVYdZaZefNjeK0=;
        b=BZpZP0c7A66wlXFugqdijkQcHQsKQSEkxfCCrVn1cS1NdbkV5a2lU2VShhUI3Pj/E7
         ZDUlrKlIqrSGpILL4KLwbI4RUTA5T4fLpfxsBHvCY9eR7Iv7oLqSQnY6APLOeALbCLqp
         Eur5lTEwc6K2+Pxod9wWj4MPhJiTqLadxWkLSt2YwxNTM/mevTXyiKxlFk9yRyQmno/d
         BJKD4hgZm+/CmRM1qDuBjqGcnnZyS1HlKjR6hJql9vSoXZMFMT6EzzTDO0eaM91x3FKZ
         jiYU0/sKdvmqzxbbM47brv9/7ib5XGs5+N5jPTfNDClk09Ya0eCDC6tiFRpyrcBWpfJl
         xPmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796764741; x=1797369541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        b=USRxiFOzzY0XDwIKoHjtoOcJSxVeIgjiRsUyde/yddGB+3nGCeOJLT+luEVZ3IZ+gL
         y4XsNeSm0XGqBx+aETYTzpfqOUh0vbjkZjdP5Y4O6X8Lm6uPayws2yZCMfzpqeFssCv+
         Hg7ICJ/vWuFjdB2wrBqbvQm1Yjvnb4+G45rCuUhg+oTxrFRW5sOlBtLKBohjSFFuNd+m
         IOwGmhiBSk5ZC0VJfPFK9LUT4JxEuRjM83OGeaDFLIeROB9YrcfCSs1hoGzgUC2o12Bj
         9wJZRo0pO1Nkz1JtnKzgtv4cfgFcfbeDWP/SguXi2bJ9jCfHXO0VUQb/XHGafyC3c2mI
         4Dew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764741; x=1797369541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        b=GoNbAj6PifCp6f9MgLCzU2UVvKZaleA9frEiI8OkJvzgZaSITXyrdtcwFN86+8klgr
         7QNROcdoIZm7NK+KDIarERjS5YJsoIMKMmhAvUCN5C+BwJo8GB7XgqCChODpS0fUNxmz
         REX0VvvDjPU0WoEvmPizyCLea052p52oOBOhb/Ikgbbt71sBHBO+xRDb4oD90a5rtRP9
         l2KArrgeZl+pb5dZqFg+fk/2fc82ThI7JUj+F7XiiXGBO3euyLrDMuiDILM2WQCoKHzA
         aWZASTW2r7o/p48r8Jbtv49IfboEVcOX3EAQB86eCy3VuZKg0TYn3gqTZYjTTGSIqRzL
         XAow==
X-Forwarded-Encrypted: i=1; AL+hErECTX2D9PmnS/p7878gcG85slPmi9eR/g+iq3DvLGvWQQQzNVFNwjv7OiwsiSkYEiLOaeIvPlictBbkbt2St4YbF2yQJm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsan79+RZUYZiOSwiqgjmrKg/+ZfuT+2Zx2thxPscaUAgH/1Ey
	gV09IZcVEJnK5X0W4b2SJqYbNHwn1dEMqX48v7ptjOCmNFRIkcXQd4K4tFVK4EF9iDmYeM+vBgo
	P+wjVwp8dwTHhiN2D/6185X6RjNXoWtMJRJBXRZ2Q
X-Gm-Gg: AZFdTZe05qNgffEPupsSEKAaY32wwkxY+jyVXGqoHV7KTVKBJp32bOl1cbsr5T5xHUd
	cY4/mrNhmvaox23fIxcdE/F1RLQQh8BUmkiLk/Rrl0ghOlLE0P9hp3m1E8PBipbBASSDBPAGJLF
	u21rrgo86LCxPIHx4lIdn6olmNVBhJpauMXv1rpJnlg6TiqjAdyrg0dddEoNKhxsB44i8+N8f7K
	KF16Ii1dlLm1RPT+y4xKEFKfvEzd3U0CDugwWOBXes9+c+X0ciUMEjvoIdbtoIpNzbd0Qdngu96
	QK4BT6kBMtWS4GpU7Jh7MD0YI+d8X9MrPrQkJTQiuM6S6BEk6+0d58YqSyklaiujTQ6F2ZKTRsV
	IWxs6VrQHWFDv0d4Fgeh18BRIeJVdPBvw0Z62j90zRhRn2vhnQ1loKltCVhWOVcX9WSEoPFeg51
	fN/3f/5WMnO54VxQ==
X-Received: by 2002:a17:902:c404:b0:2e9:6b5b:3db6 with SMTP id
 d9443c01a7336-2f42c43e17fmr5526335ad.30.1796764741382; Tue, 08 Dec 2026
 13:19:01 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092325.3563681-1-xiaolinkui@126.com>
In-Reply-To: <20261127092325.3563681-1-xiaolinkui@126.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:18:47 -0500
X-Gm-Features: Aa3M54oYbeq6f94Nffr3DtBUDvNKscZOEv98jEctrByOEkaOiLuz9rfVAg0qvX4
Message-ID: <CAHC9VhTfm_kvDmUf8FxJxo7qYmaBNYmjC9Vt3HHMzfD9yTWj+w@mail.gmail.com>
Subject: Re: [PATCH net] netlabel: fix a race in netlbl_unlhsh_condremove_iface()
To: Linkui Xiao <xiaolinkui@126.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, James Morris <jmorris@namei.org>, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Linkui Xiao <xiaolinkui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 4:24=E2=80=AFAM Linkui Xiao <xiaolinkui@126.com> wr=
ote:
>
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
>
> netlbl_unlhsh_condremove_iface() unlinks an interface entry and queues it
> for freeing without checking ->valid, so it can do both a second time for
> an entry that somebody else has already removed.
>
> netlbl_unlhsh_remove() looks the entry up under RCU, drops the lock,
> removes the address entry and only then calls condremove_iface().  If a
> NETDEV_DOWN notifier runs in between it takes netlbl_unlhsh_lock, clears
> ->valid and does list_del_rcu() plus call_rcu() on the same entry, and
> nothing serialises the notifier against a STATICREMOVE doit, which only
> holds genl_lock.  The second list_del_rcu() then dereferences the
> LIST_POISON2 that the first one left in ->prev, and the second call_rcu()
> queues an rcu_head that is already queued, so the entry is freed twice.
>
> The default entry can hit the same thing without any notifier: smackfs
> reaches netlbl_unlhsh_remove() through netlbl_cfg_unlbl_static_del() and
> is not serialised against a concurrent STATICREMOVEDEF, so two callers ca=
n
> each remove one address from the same entry and both find it empty.
>
> Check ->valid before unlinking, the way netlbl_unlhsh_netdev_handler() an=
d
> netlbl_domhsh_remove_entry() already do.  Everything that invalidates an
> entry does so under netlbl_unlhsh_lock, so the check is reliable.
>
> Fixes: 8cc44579d1bd ("NetLabel: Introduce static network labels for unlab=
eled connections")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>  net/netlabel/netlabel_unlabeled.c | 2 ++
>  1 file changed, 2 insertions(+)

Looks good to me, thanks!

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
