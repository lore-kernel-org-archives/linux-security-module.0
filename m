Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810494;
	b=GmdkfZooIDeBs9DAfZTJPFhLoLa/PHqn0VrfW2/+iiqgGyDVjJdMkLkVKLxmn9nQqIV4
	 jFILoPqSPi6k1Ya4l2GvZn6f+NixLLTw1me/2YsnJ1CT6E6lGqZrH6cJfyEmVSEgdzGLH
	 cEztoj/FBDC5XvBBe3Iu9Q7mNmX/pdx951V1/IHSkYwb6yqyzhvgB6A+V2Y0wz8Anu7gu
	 9/vV+lTLm0NTIyZAWQYjDZKiUrYfdFHzhm07GXD8V6rJl2odornjnJA3cqy+y3rSQcSFK
	 GgDoAlgF5e2rEg7D0laxoQ6uRfpbKaifXUSAVkdKe147wdhqv/k3OfSx6pgXqxae2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810494;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=BSQf5Mm/9WOjxq8L02JbW5kcZLleMBhqbQb9IHnFbU4=;
	b=DujetrqxF9A0Q+AlI8M/SH+nsgQXrq41msutjsyV7hI2q8hq7nEdOJOYr5KznzrCJInh
	 4EmBPB0B4F/6f/SFi+1hovYFpD8QiE5MOKmt7LOm0VdbXWru3CwBPCzkVeGISnZ9OtjM7
	 rSw77UfSiCaC8RmsUMVTNebb4N1yZBefuIy4DVrbfQPzug1VXQQDwUAiKlKpm1xmbSoS1
	 xyOtbs+J54rH2/YKuXOhoGdewxpBhbdGO24m30IwsaQ2p8NGIvAj+Y5E93A7d62F+QmQN
	 9SQVA99AT235lALkN6RGTxjyKAz+8kItozi2a25ZsswuLOgEOodzcmRDo5yVA8E4P4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=M0RLxPFx;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DF6606A32F
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 10:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=M0RLxPFx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810492;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=BSQf5Mm/9WOjxq8L02JbW5kcZLleMBhqbQb9IHnFbU4=;
	b=M0RLxPFxacz5k4Q3PZDQJ8oogTdiIW394puvYL6g3bAegk2qfbVvORhLVAEGBgx+
	hT1Zc840U24HaV9whSlqmKw40B10e7TwTTO4/BMtjkbeQXL1IVdr+/Tqt4iMeq4kGj0
	TzlrYIU9X4Xwg+RcuZZtumYttYsm9YmWwnK1kPiQ=
From: Customer Billing <support@mslogicmx.net>
To: linux-security-module@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a404ac9-b8a503f5-32f1-452c-ad62-1b94e50c5780-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:01:32 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8B
