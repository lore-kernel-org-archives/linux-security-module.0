Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893854;
	b=pt8IkGR+y9K6bL8LQUG1tjnGDQvqiO2f9yZM/1ipC+tD2ZjH6FCWeBnGZepw2dgtyCg8
	 IsueLBBagP6fv21/xO0P25vI7TK2AxSBEeED50c3iBbZ2q9Wj52DuSY2taGOvQ/DG1oII
	 e9QBCO1bgNNnF/OD5x8BBSA0uH0qrjgI/5YOxAlBOsrqEEZwUESR923dpWvkJ1ID4F9ns
	 njYMVp3iAkjgbOU5xnPETBbw2CC7TPrZG3i3bkLKnHlHbvrdkENZ8YJkucTVBFSHiU9QS
	 hz9atqEAaY/dxzzHY3JXtt7dSvKarK8kYvrGMkAX0fsbliYjFKfP32LEdvR8NqFs8Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893854;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=I75+BOZOKm2FOtkZCt2ekmXahDXJdAdGFDTUTZwtQHM/RQK0tjugRMMWpgDqppdm7Vq7
	 A7yOxg8Yq+y2eKbRW0lLGi0HgfeoNoxUo4sEl3KcanT7mXQJ18T+sEOd1hZlM47QO/Czc
	 AObHp6U0+34x0MJV4sRbK2Fl9fUnSKxW3vBeE3ZyIlCm2Zs5T5NNVgNTX4Yzz7WHRSeC7
	 2EtczlbjTC2VcvtRHoX5g60T1LeubLfeb8CeZN9pO79sEn4Ku35EW4jUsf6wjMq+mDHqg
	 /QPm/lqUcX79wwGPyizlLgUGolhROr8NsHHmn9Nkj8scc4+KqMhf5k9B7MlB16PRcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=1nmzHywr;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="oz/sPvf4";
	arc=none smtp.remote-ip=23.251.234.101
Received: from e234-101.smtp-out.ap-northeast-1.amazonses.com (e234-101.smtp-out.ap-northeast-1.amazonses.com [23.251.234.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908D7606A31A
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 09:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=1nmzHywr;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=oz/sPvf4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893852;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=1nmzHywrILn0nTpjEG5tmeM0XnbNplvQtIoM4EmdLJDDLn6EMCwRQjRc28J9I8Rx
	xRYb7KSP8mAyH3l2A2uj/pMl4A2M3eb34CNvzgPmcMXp0etBsUIDMzprk6y8hMJodHC
	H6Ea0EICf953I7IPcb/LjzQ3wsH37VqIgTTx1DtQrddFg93PrrPWhf+2pF4Fs9q5N1Z
	0v/vRn0X9+tGKA6oCUEWjFs+5usoaoACo6CfZ6y2fwmYGi4/eft/DMPfWHqC2bgCFZc
	9/ZcqpkEU5XHJt6amgv0CoMxeuhBV9Gqg6hT2FZIpFqtYdQ856SXLWIWodBySyUZ2Hn
	DCGJdw+FCw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893852;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=oz/sPvf4Ka/URlR+B6rH9Z0TWMtY9YBe8w3fld+T8OxQlsQDTEowCNqvxXbwkeLz
	4a7UIi/MxL7qOWyXGw+dbnCnaXwIbZ0x0/OlA1gTJJas3C6v53gPZsJs/s3TUPtzLlD
	fnsQcw59KLm5bI5E9BvAAXbXkzbn113Eo4KZBzjE=
From: Customer Care <care@chinamailservice.com>
To: linux-security-module@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8B?=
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
Message-ID: <010601a25f3842b0-fb0f0f1c-e1ab-4d03-9c71-03c47ee7198f-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:10:52 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.101

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8B
