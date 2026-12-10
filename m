Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796866871;
	b=TQ3hJ+5QbtdFlnV5izKDeEbnbQb2vO9+2+n19JJaCkbm+fSZzLWBLUqWXAUwrAIFsBXs
	 YhpZHe6YRNf91EFfDTAgLcKDX6v4ES/GeFRJ2Bf43fs42cOKIX5lSnm5I3QaT87pxR0KW
	 hQMuylDFKsYLKmcM67TCaaUKMV9gomUjMKZk/+MSraBCCJcDpZkHsWkSLV1Et1GzUmWsi
	 b08HBevH9z7a21ss8TpOopWNWUkqGhy9jurJNgN+dUfj5NZKPt/9iGyBWzJrfLVw+NR7v
	 ISktROvowB668GweRF1lp3BNxtoAHvf7LbH/ui1t4FBsSz3gfY3eG7mGKUNMMAmxiIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
	b=bybxHZjoHo2COeaMBMJWVGeHPEGCOFuv4NOa1puz0nJsGsdK+rujthXOpT2rGt5wBaKn
	 OcmvL2RDSQZmXH7RPH+LnxXjU9N7tfRzhKhKGSOHrR0h2c2WLHXPuJ3Qp+TBqJq4AynIG
	 VR0b35/85zqlz+mOL35kcKuaUJlKL4LX8FGQPpwgLvWmrzhHOqZgx4eGFEIsiGeBiKEQR
	 sE9Bx1xpCc6GONxiJgEbup7bW7rsHQT7MXEoWG2v9bVCp/o2gYRxszpCpMd6tnyxSPG1k
	 WbspINObH4AZVmf6RCpNPLzXisqJ9UucjEVPjMxzMdEXXQ2wWbE41PM+LirMqoH9sNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AgmD428t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F7606A323
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 01:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AgmD428t
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0481b35c9so11659615ad.0
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 17:41:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796866870; cv=none;
        d=google.com; s=arc-20260327;
        b=baRB8BBJsL6IhfJ+LE0QM64H/05p9R2nT+snE7L5bwK3AAHQ+eMAqnm5IsvND865A5
         SXPXvXW5UZb40J56SPwYThBaG3vgDBcjhMPqwOC2AdLh1xe8i/wmKnln0Dv+v/5rhyTw
         0GAKxINk4BrQRwshoOglgAwrB7J4CZfnsUL+HuqNchvI3RdLOORX6aI4UEJnFV8zHGpW
         XSUbVCTU1kOx/tDYKRtuO/LroVEnkFXTlJbMpLK27o/0FL+GG5kYh5QtaTrC3ZCOyD5z
         ZPM6QnzSBO2pdki6fku1S3eihmLRGbo1PE1Nwuy6E51mG3rMz/NMaw11YjhB2Fcjwg7T
         IMKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        fh=dv3swZQOb8b1uPlQGX9j3oLZD1nkwCA+UJs8vq5Fjpg=;
        b=VyJYXIgpvwcRYbrGzYnR5sW1Ibv2HKKF5tadCW9AelvFvBVkarhNyd1bjpGAqX8ih3
         j8HYY87bt4M8bfbqOkco3m0GnsqsIKz4lh+MKNb7vxH7lDgevlA6Hf86dPRXv3gZRpJo
         caUF6Fhi9rvpeaOa4IrEW6Pb2e2ufjXKP+ZHyZ6HOb1FscSWTfeX9tDSukSx8ksPmFIo
         OuTIr+eQbDwNg5CLzKH3aFQPxjpit5H76zauaniuO1s0Wl4BXL8Nbs0sjz6XcdDYd0f4
         7QKa4/XwY2zYLeDbG/0bCpcBMWaNCgPjnoFjW9rlGyJCJgstjsEXgqHKviXVSKoqJ8tZ
         J44Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796866870; x=1797471670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        b=AgmD428t67MaYKcwIhQxyuODsixal2YWmc9BLeK+c2uONjz+7mgj+zZy344pByC++U
         lV9nFl7M2yob34nAg6lJtXg+PhY/1b5W8OSrHEMdxfClqUw5GUTPoLIjWa9tbjJQP5Yn
         CF9xznGCY+QknUWDqrVPxZ0CcSPD1Vy2llQoh3+TixPooUFobpwpughxEL2mYgnTRk3N
         OVbaVr2WKM7t50EQQC5vPcwvr6fRfvSC8OLU48Jdw2EBjgyOBjjzfutokLnt7lPmHO4P
         cs4UdAtT7S4wfqifhFrCl+be3I7/2BYRZ83Z7oAw/+j1RifBeMuc0Ojt4iBYR23HCQaV
         /39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866870; x=1797471670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        b=pvePLEgQG+piWGxbvvGySv9rdVPq1IvUy2tgAuYvd2OoPRqbAQJghk59YRKI0B00sK
         ZQq/ZS7I+pxe8Z0Xp94xq7Wj5a9qA2/CYQG+Ap3q7h+WHrieoMvLxQBvXKBKv8pALCk+
         64Fruq9jWeDtpCfa5+I6VjGBSX88HXU7uv+wK444Yw2eUDQID9da78VwHEp97ws5/MaD
         QCd73I2W+GLmTsSH+zVCGrY3JHft9/eqq1Kp7uw9l6UFyDUWwoi/6C6uK5f66IvSzjkO
         Hl07VcUp0Q7UgIHbLow9t/i217PDqPAhr7Nn8QFZlJ/bKVRViDnEiloGSNB7Nb8XdlDf
         8XeQ==
X-Forwarded-Encrypted: i=1; AL+hErFOUIIIpfVCp4Wnvp7U7F30ax3n2FVsLPKgQ0WcX3m2C+vart6nx7jM+IlQ0UI4/uEbM45a/kSqWJZei1S117teGh2pY7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGaCM/1zcd29uHyWUPp1ZWuYqU3RSCcekGZZsuyGNwQVbuHCeZ
	dmFMK1MRP5V9pg+uFBzj5CpywGSWqTgMMHCvY6NHYs3mCtn1Xymbhpymm5fHzsky1b19TJxcUdr
	uzbxdvjcdJHPcLYZZjRMXg+34WqffGE7+x/bDqAxo
X-Gm-Gg: AZFdTZehk3W1/6y/ZYskPXDV2pFpoVe7lThAolT0wOCGZjDcSVmo3AhL0BzosmWMsJd
	o9ERXjLWWF1e4UlcwfxPhZPbVjxrE886mWi6BQ7v8b64cqBlc8ihChIklSzR4ciNCJDr53VsBcf
	gW/7FRVthUKXSO8N6++OvG0Pbiu/qO4sx+jl+KcBZBA8o4chqz5ndytKUzOQNzfhoDTB11M0hWJ
	ry8Z5FwTO+Z1yY9Jca0n/B6Ekd6Z4tzM0sGBXGs2mw4RkL0Sj+D1HD4/afNI+yKnrL0HMcRdB+M
	8NbTVYqeBVYuPZKyQWN8F1LAomqa0TUo5CAfeIDpuMOUa59X6sk5APdzyUgd8/JakfuIC5Ku1dw
	BdDpKB2dg4jNbhj4S/Xo+AlIWmsm5cquh9jO2Qhe11jn6Tyct5OE9MBxkbcK+I41zr2tJ
X-Received: by 2002:a17:902:ea08:b0:2e9:95c0:7c50 with SMTP id
 d9443c01a7336-2f42c57f21dmr41485535ad.71.1796866869748; Wed, 09 Dec 2026
 17:41:09 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1791023194.git.tjdqudcks0424@naver.com> <d7e10b50556ab3b79c7132018249f6f7c608411b.1791023194.git.tjdqudcks0424@naver.com>
 <asLNxHYQ/xQ6KaWy@hallyn.com> <CAHC9VhRMCfahvx89HjSoHfyKR27swLdt2HZuM1enmoi_gxRyRg@mail.gmail.com>
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com>
 <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
 <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com> <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
In-Reply-To: <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:40:57 -0500
X-Gm-Features: Aa3M54ruwVKaLg-pKBApHvOHOvaKPrRiecsCtTmLwFtp772i1K5bQKFH_84RsZQ
Message-ID: <CAHC9VhRXAF_1c708tPOs0VjvT+Mji=mP4xPa8yg18aGSaAucyg@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Micah Morton <mortonm@chromium.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFPM Paul Moore <paul@paul-moore.com> wr=
ote:
> On Mon, Nov 30, 2026 at 12:40=E2=80=AFPM Micah Morton <mortonm@chromium.o=
rg> wrote:
> > > I guess it's up to you Micah.  If you want an excuse to get current o=
n
> > > merging patches and sending pull requests to Linus this would be a
> > > good one.  However, I also understand that it can be a non-trivial
> > > amount of work for one patch (which is why I made the offer).
> > >
> > > Let me know what you would like to do; both options are fine with me.
> > > If you need some help on the administrative side, e.g. sending stuff
> > > to Linus, let me know and I'll do my best to help you out.  If you
> > > would prefer me to include this in the LSM tree, please reply with an
> > > ACK tag so I can include that in the merge.
> >
> > Thank you! Yes, let's include it through the LSM tree this time and if =
people
> > continue to poke around the SafeSetID code base and send patches I'll
> > resurrect my GitHub SafeSetID repo and start handling the pull requests=
 myself.
> >
> > Acked-by: Micah Morton <mortonm@chromium.org>
>
> Sounds good.  Are you also okay with the selftest (patch 2/2)?  If so,
> can I also add your ACK to that patch?

I'm going to go ahead and merge patch 1/2 (the fix) into
lsm/stable-7.4 now, we can sort out patch 2/2 (the tests) later when
Micah has had a chance to look at that.

--=20
paul-moore.com
