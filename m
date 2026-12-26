Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798269599;
	b=JzytP19nEFvQJTzE241HkndFkBUJ84qDXwD3PZhAr/7VBEdxs5/cGXZhTqrtvVORax0N
	 FlNkfCmCSzBFe+TP1iFI54TsAWaW1rkfwyzlXMrzYjZfhgS/q1qbDXhYdj+X6IUxhk+/1
	 EY8TqLMYZNteuVYeB7KUloSDgDQCwWRmZ3gW2zkHYWg4su90rmxHCqxicCmP/h0pO5UsD
	 JpURBXgLKECMmAVSfK6MkC5vpd4wZMRYf+cTfguRGx+Uk2C7GhZ5taJRF5IbpKh9z02Pb
	 a3RM+1N4ehQCIyOdxWOCm/njJiKJifT57/vf2+orV9tuzX5SlCwpDsfhokKc4ogtRCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OpLmdeSbcn0Tw+CI02we1yLdizDUvBZc5rEmNA9lLGY=;
	b=H6cC7TyuJK1/CRIorW/yK84v1p90Eb5Y0kN85Yo+a5VmDnvpUOGl20kFyTfNbDyYg3Xj
	 ETIcnnKK8Pmr9w/ho8+R2eqnhyGww/ILjKtjo56CvWt+oizxp/MIfkQXcIR/BMKk7vu6T
	 C/tkTbN9X0NItwhu9oX4HRao5QNS3Y/VMShnYUeVUNQ5CkP2J+r1JD3LYgUUyE4IAT9a1
	 RMixN2IrsekN4y37ccy01E8KovF69FFVr4QK9ZGZuY18vr+e54SnaArKng+3w/3vlUtvp
	 bn2zzQjkaS15g/60H+KeuWVitHEmIz+DsR3oRClfcVDQe7kemGfd0uc+ZYxIsvbLgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6+iSd5O;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9EE606A31A
	for <linux-security-module@vger.kernel.org>; Sat, 26 Dec 2026 07:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6+iSd5O
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso2622159b3a.2
        for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 23:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269598; x=1798874398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OpLmdeSbcn0Tw+CI02we1yLdizDUvBZc5rEmNA9lLGY=;
        b=F6+iSd5O4pWPsmUtDaQzEKkbmusdgrY954HuFhqwDoBO/6o5c/lVGvbT+r58Sl28Ap
         lC1D3cajCdphMKPBkXkri+0YBxdCgt6QeG8dYA0UPz+7uiz6Q1EhOJLVVLx3hLSBAYch
         yVNcwIuqyGCP6GrorEI0VToqrbKVBM47+FaxeL9QYht6J/jTX3NGtq7lYgrNBPMwQuf0
         Kn0gWdaWsTF69Ds5oNyr3Wn4iucj+bRgqLbcsmoWVmVNNv3YQQIkX1chef/B06JuDGXp
         k7KPBqf7hDQBbqtIxWPrLKQAx+RMil67tzBFPKrIYGlMnsXg7pmMQY7Z4yHQpzDgOHzo
         Z+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269598; x=1798874398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OpLmdeSbcn0Tw+CI02we1yLdizDUvBZc5rEmNA9lLGY=;
        b=c5ap6HuqR6i6+a/NAj6cfWxTku2BTVjn9AMlKfec9XCOz0VYZKkN1hLwI+RI75sZm5
         e48wAgW1En3jKa3EnxbzJpQM084LBTwfFwNg9Ki5taOiT5hehXhjCHPpiS0jcuoxyUPt
         aFGx5a8c8O/ssh7aWEvIjK/SVbpZ1/pOqn43vkp4alsUxUJq1Yt47BamdbItoNMc8u1p
         xhOXodrzjhUZsVnwXbau2B+LgkigzxAciZxV906t4mIQ/JJFd1jRQt5Hy+dn5ITajp7o
         iTcgMkLvnBVo61zyII+0qYZOD+vJeK98AQidIlg0eKRSdkc7QcDFHvYckb1YlqiT1qeY
         xTlg==
X-Forwarded-Encrypted: i=1; AL+hErGnIBVeuBRsyjlJ6y+khxHokfZki7YntPKRJq78fAwg46d9YeLXujK/Axyv0fkAMG+lYVsQWdUmFd0d08A4L03JEmfnaso=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAlYQvQItwGfwtJRStiKpBXa2n/R45x34KKqAz7FN8qlkbLhEb
	l2TuPnLqdAoKAGSXA8HyCiYcKi6QXnAKq3QLJbuDIRm0S33jFa68ZgnlzZYgzoY=
X-Gm-Gg: AZFdTZceEv3hSjscUzJbiNML+HrhtauKb4TipECROuhxOqKfcAOhPfZf8ktMC7e9uFL
	3YKJJB7ATz8tc6OemetSlfhH0mu8hTgdmATVjhjhOM1RjzZpD2BdkRk3nr7jpD3T8NttESlq8mi
	V4glV9lNs5kUy+dEZf9Bd04VRZ3HJzxyqBcofuG6tgtVSjcemecXuetGFVADQYTSlx6rOF4TBn9
	YaL0Db7DHFx5NnNSeKDeRYZErzSGjskbtq/GxyX/986bDFd7dF+5XdE17qXjDDkMciIZGmlNPQ4
	gNU+Uu1W1kNexCeuaRmnrMRJpZ9kT5ZfzcPm2BuHgMo42fKQWN5J7WPcrLNfFSLoaqn4jZRbKSf
	eFqlGlnZBbRSPlrBZ+FOAjbBW4pMj8BXcdL8ENUZXPZLuuwHlQlQj67tYDsoiNOdBBS9C7y13Kv
	dn+hqaBv6fjMD+7HYfbzWhHpxTzNKNjKA9e9mWlkv2leEzubIgTT1uedx8zurHlqK4r51ctEGMj
	ygVL85cEXZ+r5YxcAnRfsOK49bTUxAXXPW1AYzU2VKMK2hTaopVLZIXriPv3K88FFw8ZfDjvu6y
	ui9xCncls48dtp1AWCEBe82eHTNdoJPMLpYaZNEglKi0qpDxGP/8NjUYHLeORXH0/rCKl16oXi9
	vYCZmK4RuZRQH
X-Received: by 2002:a05:6a00:2b98:b0:8e1:3062:d2c2 with SMTP id d2e1a72fcca58-8f274d7998cmr9718579b3a.27.1798269598338;
        Fri, 25 Dec 2026 23:19:58 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529c6sm16070648b3a.24.2026.12.25.23.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:19:57 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] apparmor: fix use-after-free in find_attach() after the xattr check
Date: Sat, 26 Dec 2026 16:19:53 +0900
Message-ID: <20261226071953.2045968-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226023209.117129-1-maguicai@kylinos.cn>
References: <20261226023209.117129-1-maguicai@kylinos.cn>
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

On Fri, 25 Dec 2026 21:32:09 -0500, Guicai Ma wrote:
> This also applies to sub-namespaces: destroy_ns() removes them via
> __ns_list_release(&ns->sub_ns) without bumping their revisions

Right. The patch checks the list instead of the revision, so it should
cover sub-namespaces too. I only tested removing the namespace the task
was in.

> restart: does not reset candidate, candidate_len, candidate_xattrs or
> conflict.

Agreed, and with only my patch the new restart can end up using that
stale candidate. Weiming Shi's patch from November fixes this. It takes a
reference on the candidate and resets all four at restart:

https://lore.kernel.org/linux-security-module/20261107183514.1575928-2-bestswngs@gmail.com/

Both patches are needed. I tested them together with the three cases from
my changelog and KASAN was quiet, but none of those tests had an earlier
candidate when the walk restarted.

John, would you prefer the two as one series? I can resend mine on top of
Weiming's patch.

> If this moves to a counter under ns->lock, note that
> __replace_profile() calls list_splice_init_rcu(..., synchronize_rcu)
> while holding ns->lock

Thanks, I will keep that in mind. The current version does not take
ns->lock there.

Thanks,
JongHyuk
