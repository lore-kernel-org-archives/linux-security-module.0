Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433710;
	b=Iwi8vaD20nKNSbckYsAT/9goXcMZrtLxQFMgBrRk/pewXlO/Lt84USJjcvHKtdiDchBq
	 4wa6ldTP+HzJFVrUB72jIQenqV6FgOUwzlbKKi9FlICTYhS3RM0lynlkOcbClKrye+avJ
	 7dV3j4AAADONC6+BzTOR7sn0K9O2/LHWmkzc8DYJBV8F9EKG/poeftEQ8NWemkAtRc028
	 vuglARorCiGTLka+3PMZokOBOYQf/UoyR4ovGTCQoTdl2ijgJ9FOLzK9TYrUM3mT3OZlI
	 devkAg8M9eYoVBqRxmyknA3Oh9LHaE60Fqys+7ZzCKWAKFxMSaKmcexK1IpYncD5XIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
	b=1sBWvODGGKutDH1xBlCYw7hq5+bpwwiRZKKCwH0F3H+ltviKfZA4p8/H4xevZfpWmMsN
	 LFLH9qVfQTqAoscMbfT32NDgJxezvX3m+HQth0VobdE+B0pKvSru/H8uEiYKULDjQGRij
	 XTaYkwwKNIxZ6hBFlHG6UGLJAav4nxpdNl0eieS+DJ9pM2UbilIwS2GEGK7LitxYbNbwZ
	 /v8wOF89LinOOcM9oeCR5F0Kxyyjz22ruAL67pCipW0yrrfXHVhmwDgDWRJfvoQpZI8mJ
	 W1dzcOW/46YBDvhFE+UYDro+PjrzqAFzS1WhHBBkNfT7PAGkthSoEILq0smRt/niIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D98606A332
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 01:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D98606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so902944b3a.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 17:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433709; x=1797038509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=CLdbrdhbnKBRsAyP1OuNQqmisYuG83Z+WDT/tRErAVG8d2Mm/phC22OUyToXqb9dk1
         QYMIFIhHIBQUZSZFS1gANrCFGjBeJdxeNCuQGsPRhV/0f+rhOHnNYtkRwMxpnUEq56bv
         sfL0hWRnCYrRPOeWIb+JjPuFSHZhLUFiBq4BpkFd+XfnEaRjE+/XL5oVtlpUwgAa97kl
         YleE0+TQrp8yiW0ewGwLqllrjnHfOfoo5sE/eLA3ezdPtPOWucyAoLm+XYgNrh3NA4Js
         IVV7RoPZYQwI7LFAc4jST2WPPNAz6K8w5e4T8/UpIevg5GT6+5FdCIjWz7aHV/U/N7Dt
         kblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433709; x=1797038509;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=cdnIXX2i/aMPXTz8Q3uWjaz6Fn60pHnZD1m0XpM1YK+sYPZjw8nltJdzOM0A3jt4Tf
         NwRzJMxWKcTP4vXwYpTawhDAy1E2SQXrptnQVSn4KRYN73r8sqXfQ1Lp61CnoWS/M5C5
         g3nL1Xw4ruUmvp8xahSFoH3YGBdbbjMtUCn2ZWIAIfRRJ1IpywU6rp6qMWxT/B+n2Jt0
         XD4yvnalXnQrpD1QAiE57h+efuCW/7pQG+1WZnVirHfKk6o9MW0rROzQs5kT44MuhAJ5
         rctWQYSG2rdt81EtfTmyJbRWUVbjHOchzgBgFewhIHQ1Op4Csbvmq9Sarpm2tXatwjeE
         hPzw==
X-Forwarded-Encrypted: i=1; AL+hErFcMRDrCD0c7yVnlaNOwGJO5BdkSjWb/KXGhjzmVoj1tmobTV6GelJDCGFDGdsFUOHTf4TS68xw0hKcjb0d50UKrDBa404=@vger.kernel.org
X-Gm-Message-State: APuU4Z817uybvAixZHyLn1NgT1fqNOKt9yhRvb6ZwG49oITHPLn1pl8r
	+IhGcVTola49nHol1wKs+nFY7LL4HZcHAN8n7JqmLIJrceRWKprGs7W9
X-Gm-Gg: AZFdTZdVTimJrr73q3Vat+GaiJC3+aaSh2Hab/oTAWXTOVxE+dv7edqV+i6R9gAJxVb
	Qh6g4rvBkdYFJQp2KqQoaa/eObRCUFFm/7Ozr3pxo7T4dg/HqomKXL1kYyRWvCMJqH55AQFdqd+
	I+BMA4PrLA7hIyu3ASNd06+GXphhm+gBg6oMYZ0AeNCJBIXcL6IQBZUlUTzKGARt6gWvm1vBWjl
	DwFn2ao2Dwg2TjucYw3p+RMyocu2sFQBlRJAlv/e4b3TVVZMNzB06sr/rumxgQYYdbACCL3LJdW
	aPN33Lo57T72fg03bNkImIZj1zOPef9GYUk0W95gI528krzXKMWqzF+ogiCIGd6iyilCwDFuU+v
	vNomZNPykaF+Iw9W7VbwxxZqXKnHH1jKEEgZihog1jpDMkrU95f+ByoinScVQrXvd6XZYw1h3Ox
	Pfv12OA8SXNcEfdZao5y0IPmDcbMPjKsrD3BnhPqlXULl0bqDkdn0hEjVeJUi2ueS9XqHNcEDNq
	aJ+mKunxIxq5guSNmVgP15HqklZm49S9HjIpE3NzueHUktS2WbirdeSMBXvOo1kdwY+MeoWR8oA
	cq+L4tiKDOA/8UakICi79u31jpQAvdfO6FsSjrGf3zGRp0eVY09jPXBkpXb6u8fRhZsb2tvRfB+
	1KzeWK789O/QtTEvZ7wyK39gPxNOfoOZ9aaEW
X-Received: by 2002:a05:6a00:178d:b0:89b:6041:2348 with SMTP id d2e1a72fcca58-8de2c66ce18mr2483103b3a.7.1796433708943;
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm2514762b3a.16.2026.12.04.17.21.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:21:47 +0000
Message-Id: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
To: "Kuniyuki Iwashima" <kuniyu@google.com>, <luca.boccassi@gmail.com>
Cc: <paul@paul-moore.com>, <andrii@kernel.org>, <bpf@vger.kernel.org>,
 <casey@schaufler-ca.com>, <daniel@iogearbox.net>, <eddyz87@gmail.com>,
 <gnoack@google.com>, <haoluo@google.com>, <jmorris@namei.org>,
 <john.fastabend@gmail.com>, <jolsa@kernel.org>, <kpsingh@kernel.org>,
 <kuni1840@gmail.com>, <linux-security-module@vger.kernel.org>,
 <martin.lau@linux.dev>, <memxor@gmail.com>, <mic@digikod.net>,
 <netdev@vger.kernel.org>, <omosnace@redhat.com>, <sdf@fomichev.me>,
 <selinux@vger.kernel.org>, <serge@hallyn.com>, <song@kernel.org>,
 <stephen.smalley.work@gmail.com>, <yonghong.song@linux.dev>,
 <brauner@kernel.org>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com> <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> What has been changed then ?  Any context ?

bpf lsm can do a part of this filtering already:

  hook                 runs in  socket types      limit
  -------------------  -------  ----------------  ------------------------
  socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
  file_receive         recvmsg  all               final fput() in receiver

unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
unix_stream_sendmsg() has no such hook.

