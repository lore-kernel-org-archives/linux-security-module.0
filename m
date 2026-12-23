Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.32.46.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027422;
	b=V2NR40XrP8P+FHqep+pw0jUFdwOgwhGYx1L7TVGJxXwxefwG03QLEGCXDx2rjnfk98r7
	 +theCYuTe9wDr33L56pFADndtKt59rVHJlIQx/2slbRKA+idM7ZmBQ17yWU1OEd2K/gOH
	 0KkBTf942QNLe6l3DiE9WOVL6hlYSc0tblfg+ycQsAEA2jk4ztvGxLodTxpwp75d3SH6e
	 gSUA0CnBrldNpphZP7Yc06L5vocHfCj671BHBPeD78RbEgvgIP33HAzqdutyZ9D1cb9ot
	 Ft0OF2+hPUAOYN4DNhM0KzNi6DjuUdKIDVSVuUSyP+qr/0RqrBaZ4Q/LTVZpkQIk+UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027422;
	h=DMARC-Filter:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy:DKIM-Signature:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE;
	bh=yvlxMeH+u0Wv1f++GQsbgVfntc+p6z38EMi7EFTMQQ8=;
	b=EAh7B7EywsB38dubmGcUJUs9PBjNnoToswtLiaBJCVCAB/a6AHLr/5D4LhX7Px7iMTnK
	 0I1a5yzj28SsC8utKZuT6+goOkBkCgoNmcd+bIDlgi7LDVaeI4/sNKaxTg6CviQGpXM+9
	 ixHZ15H5Qi1+tSUKy616dTyvBZz+Nw4pjGidF5jPY60qjMhEa7eNkrtgOagIZFWMQmzwD
	 8lgSrCeVX6MfVUtK1+eYNYEwL8d388kbmDQmtrShOyTIAkWw39jTy2fKwn50ho+fK+Mgu
	 q+d7pk0/zRIrC19uMT3cYc+vkEOgLyXR37DWWcLOag3kygZPziLmW3T1BUp8ZtlokEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buffet.re;
	spf=pass smtp.mailfrom=buffet.re;
	dkim=pass header.d=buffet.re header.i=@buffet.re header.a=rsa-sha256 header.s=ovhemp1250268-selector1 header.b=nEM6c07V;
	arc=none smtp.remote-ip=213.32.46.72
Received: from 5.mo17.mail-out.ovh.net (5.mo17.mail-out.ovh.net [213.32.46.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89FC606A333
	for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 12:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buffet.re
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buffet.re
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buffet.re header.i=@buffet.re header.a=rsa-sha256 header.s=ovhemp1250268-selector1 header.b=nEM6c07V
Received: from director4.derp.mail-out.ovh.net (director4.derp.mail-out.ovh.net [79.137.60.37])
	by mo17.mail-out.ovh.net (Postfix) with ESMTPS id 4jvVyC1M2zz81nx;
	Wed, 23 Dec 2026 12:03:30 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net (director4.derp.mail-out.ovh.net. [127.0.0.1])
        by director4.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <davem@davemloft.net>; Wed, 23 Dec 2026 12:03:30 +0000 (UTC)
Received: from DAG5EX1.emp3.local (unknown [10.108.54.89])
	by director4.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jvVyB2TCcz1xyd;
	Wed, 23 Dec 2026 12:03:30 +0000 (UTC)
Received: from [10.0.1.3] (88.142.38.18) by DAG5EX1.emp3.local (172.16.2.51)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 13:03:29 +0100
Message-ID: <93a30b4b-b0d0-405c-9e73-2c52e8d140df@buffet.re>
Date: Wed, 23 Dec 2026 13:03:28 +0100
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/2] selftests/landlock: Add UDP autobind race
 regression test
To: Beomseok Kim <dilddream31@gmail.com>, <mic@digikod.net>,
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>
CC: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	<linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<edumazet@kernel.org>
References: <20261213014811.637568-1-dilddream31@gmail.com>
 <20261213014811.637568-3-dilddream31@gmail.com>
 <CAGC3ukT8POOEXwMASE4+Ld6fjksK2cTUSw6GUU28vC2NouZVdg@mail.gmail.com>
Content-Language: en-US
From: Matthieu Buffet <matthieu@buffet.re>
In-Reply-To: <CAGC3ukT8POOEXwMASE4+Ld6fjksK2cTUSw6GUU28vC2NouZVdg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS3.emp3.local (172.16.1.3) To DAG5EX1.emp3.local
 (172.16.2.51)
DKIM-Signature: v=1; a=rsa-sha256; d=buffet.re; s=ovhemp1250268-selector1;
 c=relaxed/relaxed; t=1798027410; h=from:to:subject:date;
 bh=yvlxMeH+u0Wv1f++GQsbgVfntc+p6z38EMi7EFTMQQ8=;
 b=nEM6c07VVpnAQi/KS/MgQr07LKMPt/PqCD07sqNUDGR+fjJslqY3kThMjaAjvIqH7IP0rb1G4u6TjlYxqPd4tsoHK/sepzr7Lv/LdnEdZLmU3w1zB+jGe9lM+Ndgn8kxYQnJbd/jUxpc3nsgjLXvmEjffRHCmdbxR+tJonB6IWFsr8GFPjEP/1nVwOH0WtDDNK2xzxkTMqeH9arL9jf3HmX9BMLyNQIm4k+U02aALx3hT6I2wTRQM2KSWEpZozzMZfo4HDx3k/0yFr7N7Fpwy2QuG8KO7jTqkDOLsqW2zl+8F2i4pf0wfNpSuKPxwArE2GOym8ud4PVn/SkIW1v2QQ==
x-ovh-tracer-id: 13299692650068992702
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTF9SGJjxmphrF2voVa28ZM/uXXrqHD4KtEHewnnuGkSEvtmy4QXX9LME9NkWmKEBw+iMJr2p+jV2wniUWPQJG4Dw40yziJyBqurAm3AMSnOaZYtm7G/UW/6/7Ke6USeCPeWwtUJNfweg0KNPEIewoBEQAUuPpeyqjQDt3urB5sw52ZLggFYbus49wBN172oRWZ8jqVADiifyXt1vr08TWvvoI8Oo9MYi/qKDvR7Mo/IrK7d3OP0EUuJnT7gVIrObx9XDd28HqX40GmipMhZ98JoIGpsM80uAnLvI8uK8zkzvKEcxXA/kCY3wlqw6BKpeZvn1kO50tlMg1sObaDxaYBnSDIuX7Fru7GyfiHuhAXJ42fiHnsJAAR4ctEgW4BS0bsprSsqRXWINen0PI67Qs5mtq3RPZT+Yyomv3x3tBc32234vuJkq3UesQveLV7p5h+O44P2gTZxC5FmySf/RgNdA732cYu10ubNrgNNx5thVTcKKKjfpAJUM3BgvaQUvCZWw7aEZ2tKtdkawbdCVKtuX2JD6T6xHFcJBZtUfTzGcYasLyNloR/Uz+fKlHYC+d8LzIKE1l6JYu8ISYfE26vvq3C1zirs/CJmSmugvysLcjbPzjqQ1fe5J1Dg/tNKebaPxWylmmAohHGSJTikQfCa/PG8uhdDRhsKpOOF0ElEWQ

Hi,

On 12/13/26 3:44 AM, Beomseok Kim wrote:
> The fix in 1/2 is unchanged, so review of 1/2 is still welcome; v2, with
> both changes and a changelog, to follow.

Thanks for this patch! Indeed, trying to use only the pre-existing hooks 
made the check complicated and racy, and I don't see any way to fix it 
without adding another hook.

Another angle could be to "downgrade" the guarantees offered by 
LANDLOCK_ACCESS_NET_BIND_UDP, to only restrict binding to non-ephemeral 
ports (and always allow binding to ephemeral ones). But the best outcome 
is if we can get a proper hook added.

I just found a small issue: you updated the IPv4 call site of 
inet_send_prepare() but not the IPv6 one, so it still propagates a 
EAGAIN instead of EACCES (an errno consistency check in selftests would 
be useful) :

--- a/net/ipv6/af_inet6.c
+++ b/net/ipv6/af_inet6.c
@@ -629,10 +629,12 @@ EXPORT_SYMBOL_GPL(inet6_compat_ioctl);
  int inet6_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
  {
         struct sock *sk = sock->sk;
+       int err;
         const struct proto *prot;

-       if (unlikely(inet_send_prepare(sk)))
-               return -EAGAIN;
+       err = inet_send_prepare(sk);
+       if (unlikely(err))
+               return err;

         prot = READ_ONCE(sk->sk_prot);
         return INDIRECT_CALL_2(prot->sendmsg, tcp_sendmsg, udpv6_sendmsg,

Side note: given the two pre-existing (data_race(!inet->inet_num) && 
inet_autobind(sk)) optimisations, it looks like it's accepted that 
processes can send datagrams with a 0 source port (I had to try it to 
convince myself it works[1]). So even with your patch and 
LANDLOCK_ACCESS_NET_BIND_UDP denying port 0, processes will still be 
able to send datagrams with source port 0 (and never getting a reply, of 
course). Looks like a pre-existing implementation quirk well outside the 
scope of what the access right is meant to enforce.

Thanks again and happy holidays!

Matthieu

[1]
Link: https://gist.github.com/mtth-bfft/1827a3ec7a4dd1e5082ad7b4777229b1
