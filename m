Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327022;
	b=qL/QbpYKG7+OUIRi8M//7In1pJAKuq7jPd9Mr2XjyYC8GDWToSZ/RTPj9M5eGI9+cq1L
	 Fli9BliWN57fAzr2YbwtcmLKoekuKYCAdzvTh5Se9vJmkU9+ZOFy26bqs9GnYYb6wzXwl
	 E0uv3SUV6eDVbyb0goEsoZcpLBF9NjLek1cdW9fcfkiqvBQxOQtRxD4dcNgN7pbLPhN1F
	 Ihev/RnuF/8Bwc676owaYIi8R0Y2lnyMgR+FNo2+3NcUgVVCM2CKTHfNnjNtm/CbeN1RW
	 a2BNJOChdC6uM2acRaUYX9g+AxJXw6y4klU8OmKiiURKQTOIKrR5wCOWWsAF5jkruuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327022;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=Q20NgBIp8kxYa6oNEo3TEEJPhTUb9/tExVhnWZpB2xE=;
	b=c1BVZdwsCj2LOZYtjE+7TurjCRNy9E+zYdEbkHI5oVQNJ5XMdEOSxP9GeJ4p6+IsMflW
	 URwhvCM2qfvJSi69o8CMQ0rA6lFRhp9Gts5nGENbc8eTuWWXjaRK0AlqT4VeMkRF02vWX
	 aI1P3Km9j40j/RqOu076dmWcGQoXy7mrcmM84Xy6/vciijVg5+oZ2JOEw0WL+v7u64/Ol
	 yH5b+C6MKsRGp7fNbpa/QgOI1nuteXySwymDZkyb/Mv5QnvGbMVBdmDClKDCPxjIm9qPj
	 6ddZLUDatAKMs93a0f192H+rSSU/zHJos0xVHU4H57/1idogN71JGvDh0/qsiKrbmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=gMFGdFAh;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 6B9F6606A322
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 09:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=gMFGdFAh
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <sashiko-bot@kernel.org>
CC: <linux-security-module@vger.kernel.org>, <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH] apparmor: fix out of bounds read in unix mediation for short addresses
Date: Tue, 15 Dec 2026 17:29:58 +0800
Message-ID: <20261215092958.84504-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <sashiko-outbox-270096@kernel.org>
References: <sashiko-outbox-270096@kernel.org>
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
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc8.internal.baidu.com (172.31.50.52) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1797327007;
	bh=Q20NgBIp8kxYa6oNEo3TEEJPhTUb9/tExVhnWZpB2xE=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=gMFGdFAhRhbzJJjjVv5HEijEf/vux6Odq7trT5cbBItf+TVwBroTd5dJy2ZI9ooOo
	 4ZO9+aAN8E3W8DUGvGfCPTu1iKswFz1g7qVoOjuq55W0wzzUaPDILamQDYeT+6NMDX
	 dsJcTtt3PqTYAwqjb8Tv5gs1U8epu3GmqmrFNKPox6mx5k0T+pOngF3CTW0V7sSBEp
	 fC535BA8+SYVCotS1ndbs+yQPc/6G+QZH2b2RTUEYr3xAZXVFr+Fysqblk1g6myTvW
	 9IxL3DoAR0Wfz1L+0EB1G3OATCGIRYz4h4Xs+X2C8NZRpRBNsxblSTTh/bOp2SYkUi
	 SsysXjdgPrpMA==

Sorry for missing that upstream already handles this. The issue should only
occur on Ubuntu 24.04 with the noble 6.8 kernel - I can still reproduce
the bug on 6.8.0-149-generic. 

Please disregard this patch.
