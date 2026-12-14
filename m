Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218962;
	b=qUn4tBSUNgwg7DX24H3iOsEf/yAD8e2PkR4mPLcsg4Z/5CjiWyXNSeGiSjMYVESaxoFg
	 2MyNwWmvfoIfmyvhulBeLoBmSetHEbnTLRbh+KlyqZomlLEmKLwtt0PN35+vonaVhpA7F
	 tUXveJTWIGSz9LO1BCB18ez3GLnj50Nqh6fSSLCfZ9RvZhxGCQ9mweBcrXeRdm0LTVA7R
	 FL9GsWMZcxFzsp8vaQ4ID9Ait3V7MYXO/yfSn2c2F8kPp4R4fut0W/lZ00puHV3hHsEli
	 STERaliwn4UGikQMjaVLc4gSISTLAM1jUV6pUZ0KEnt/BYJGBcPSjxwP95w1FqB0HGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218962;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NA1J456QAKNMv/RoRtUKhrp0g47l+5FgYx1kgc3F+GY=;
	b=fkm1d2EEvZG7pmXBBuTmWvIIu/grn4/3RnyMGDr96bIUZ6CPQucrVc0Ic8DyhQsPijJP
	 E5tV0ISLxkdJA72774ttpgPT8fViLrJCjXrTWYVc6IUEVyMBW5JaklE0Z79ZwpskgIg7q
	 H7la15GfjTQK2TBURh4qXK5YFjX5sMJ22WYapvO+SLpKGQWhZX4tyTNxvDLaQC8u+oQdS
	 JFM+Wwjt6Qg7DdX5V/NOIPjoe7guOx1OiKmvwtcFz+cmsOFeVt/imxscQrVvIHSzr7nWS
	 03O5hv8nKjE8VqJBsl+fsKCorNsvwZKqu5FgmOFetjVec4fTxFyIChu/PsowpE/hjkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=J4DV8Hgs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.8
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012008.outbound.protection.outlook.com [52.103.23.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1837D606A31D;
	Mon, 14 Dec 2026 03:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1837D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=J4DV8Hgs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdA1c7ABK8cL1AK3HDmKrtAE9WzMkTvXdf7Ge8jnvALHuW9oHFcxYcDxPQJsLJLfyVxoySF23yQ26nXv8bYG5deY/zowXaZbfgVcxxBU804DwItAQLfc+iOgGj+ZvyALVZoQ/3xjogtrrC7hfM2u0kq4FQzwjViuGZqJ3GRnP976scuHE+pwKXa0h7n1B4ZZxgPxxVxdRVcMtzX7Pbd6/XtWQGNjB6m7gWSbQTyvUc6jipjOsiC0IvgJZGEJ7nkjKPphR9lhXWib01d2T2p2xYXAd0sW62sDz2CxlXlfKBgHLWJ69whMIWBT8DYbhRtkSQipc75AxESBuT0zL4TDdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NA1J456QAKNMv/RoRtUKhrp0g47l+5FgYx1kgc3F+GY=;
 b=BbcCWysa/I5KOkfmkbzwIj7J8GWW1bEC0WBi7u/4Wgw61K28WewLyOv9PQvmU++Y9ruVYwASr43LDAtYT09JQS/59UNg56G4J07tNrzDcXvcf1sNydxp3O3QPf1+Ftspp1MRryuVza4ikfHe2qyKiol0Ka/XX2g/sakPAFRi8zocKjqykkZfMO/mkXOb9zqpezc7N4a6EmqBoOA4pIPFYEafdrL62funDtpW/FcjH6tIIZIcDg7MZfSnVgTIoxUEOGoZoGiJvcPI0sHWIDq4zU4+dKs8mCLJLlE158Ry0zrDdLHCHWjKthChs6l3PXmDLpZNPePLZnUgBvT83NRBHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NA1J456QAKNMv/RoRtUKhrp0g47l+5FgYx1kgc3F+GY=;
 b=J4DV8HgsNqAcihfICZrcshkPAYoUGwJtBPQc6NXw6ifbK0a982WETixIwMiVbc2LWeqL+YJyZUsvSV3hj0az5eNHdDJirGrwWZzZSzfdO0BPIw9NCCLj6d52tcEEy9tWcoRJxfDjdthHsgKBA7YkWjlMJTE4foY5+AMITB3vv6n1TdfS+aadM+LRU+F2qazy2sM2QnfcbmcVkvBGcfb2MeZnSLy0cQcsTxnzKL4xI3RSLimWpH4o6XrlNe9AXJNZAY26I9oC0QqzJB2sHni7GpQZT+4YeDGbilhSe0o/eGIaXoybb/BZ2GH055yviJR7922A57wRmAct/3LCgfhbcQ==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 MN0PR20MB7242.namprd20.prod.outlook.com (2603:10b6:208:4a6::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 03:29:20 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:29:20 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "mortonm@chromium.org" <mortonm@chromium.org>, "paul@paul-moore.com"
	<paul@paul-moore.com>, "jmorris@namei.org" <jmorris@namei.org>,
	"serge@hallyn.com" <serge@hallyn.com>
CC: "linux-security-module@vger.kernel.org"
	<linux-security-module@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] safesetid: fix use-after-free in safesetid_file_read()
Thread-Topic: [PATCH] safesetid: fix use-after-free in safesetid_file_read()
Thread-Index: AQHdi3s4fuQr8YXIc0iF05UYdc2m7g==
Date: Mon, 14 Dec 2026 03:29:19 +0000
Message-ID:
 <DM5PR20MB2134F58603B3508105CC741FD2502@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|MN0PR20MB7242:EE_
x-ms-office365-filtering-correlation-id: 65e39943-322e-4782-0c39-08df599270ae
x-microsoft-antispam:
 BCL:0;ARA:14566002|39105399006|25010399006|4140399003|20031999006|19101099003|8060799015|19110799012|8062599012|31061999003|15030799006|24121999003|22091999003|24071999003|41001999006|15080799012|11031999003|40105399003|260806224601699006|261005200801699003|261007181701699018|11120399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?aFZQcTgrWVpxNzNCMVZOQ2hFeEUyQmE1Z0lVVnVQQ3lUU3BzODBzQXBBK3Rt?=
 =?gb2312?B?Ylhqek95elhuY3diWWlJUHpxRjJnUEdsWCtnN3hnSlFRc0t6TllSNVJKU2JQ?=
 =?gb2312?B?MDFkL04yeGhSQWFKY2tTRGN6SUJiOVlRTGFYSWR1dWdZc25aOU5HZGJPZnhj?=
 =?gb2312?B?S1FiYjBXNEFGd2k0T1FtUlBIUE1sbzlrenNwTURyL2hDdld2aU5xZllLMTZL?=
 =?gb2312?B?Q0ZFTVJjZXlrQ3Z1OXBTWjRIZm45dytFMGYvRHpBNVVpQmtqM0NqdExnVkRY?=
 =?gb2312?B?aS9RUXY1WnRsRGNoQVlHcnk5MzI1UUxtRFJUajBsU25vbWZEM1orWTA2dSt4?=
 =?gb2312?B?Znl0Vi9wV2thbzBHMm1LWlRYWU5YVWVsYWNZMnd1T04yWFIwdHlOcjFIeHpN?=
 =?gb2312?B?bXhZVStvQlJNWVJwTzgvSzM0RUVLVmRhV2psSlc2cEFhb0NnZ2Rqb1p6dXZS?=
 =?gb2312?B?QVZ0enVSOFdMUkNTZWs3WXpqTWVaV2Y0RWlhbEhmTVRnWTZTM3ZuRHdnV3VS?=
 =?gb2312?B?TmtPQ1MzY0tybkt3VHR3NlVEai9kNTNDMEJPR2Z3dExxVkJ3cUdubEtjNklF?=
 =?gb2312?B?ODk0QkltdzdUQ2ZrVDd3QUIxc09ONVY5SS82eDNJMHVwR2g5bm1neDAzbmoz?=
 =?gb2312?B?VnVHb2hDYVZ0c216QmN1YnlaUEh4L1h1RkVxNDJINlVlS3Z3WFlRV3AyRnJW?=
 =?gb2312?B?UjRUckMybWpNdmhMb3lQOHFTQndqTDZraU9Cank0TGUzVnJEYzg5Ylh5Q2FU?=
 =?gb2312?B?aWhmQ2JaSXNVZlVkTUUxU3J3cHdvZW9Ld2FnY0M1RG95bVd3YU45VHpONEdU?=
 =?gb2312?B?OHpRL09iWUhGUENSS3dXMURrT00xOTBPSnB0TXBWUlpxR2VGbzY1MEFvY1lK?=
 =?gb2312?B?cE02cTB4L3NNZzJlMGRrMFFlaGZ6UEFLWVE1NUI2c1hpVDNnWEVqQkd1K3Fy?=
 =?gb2312?B?VFpqYmh0eHBVTWpmVkZBYWZaVU4wbTZDbXR2blBXOEk3RldmQkRyNkMwYk9G?=
 =?gb2312?B?ZVlJNVhjS3VJQ1FFcFRFZkpJK3R4UytNblpZd242eUdlOWdWT0RkWFlsRGlO?=
 =?gb2312?B?dUpXbHc2Qmt3b0ZyVnJWYXlFZ2lKdC90TG45NzZ0eW1lU3ZYL3NpRTZjM0Zp?=
 =?gb2312?B?OFVacytzQll1VjFJVWpKdkd4S3JJME5nMlN1Vjdkcjhrd3pmRG05ZVB1Q0I1?=
 =?gb2312?B?R2tVVW9Gand0WGhnSktFVUIrRU11ZTVIaFc3TGhGMGxvKys1TFF3d0JVTXZw?=
 =?gb2312?B?LzNKMHdONXVncldCOWVQa3JKdC96RzZkQjdxVFpZSTZhYUU4STNQWGtXM01h?=
 =?gb2312?B?KytEUGNiTkYyT3NnMGV3Vkt2a1BSWnNpN1ZhQ2tmK2t1TDNWVzNGZGJPTG40?=
 =?gb2312?B?Zk5tUG1uL3VHVVp0WXA2eWUwS3pBR1JJajJidXVWeE5HdCtwNmsza1NGTklt?=
 =?gb2312?B?N1VCN0tjeXozWVBpWnU1Zm1ELzB5T1ZWTFltZXdscWpMYjFFVXM2NXEyTll0?=
 =?gb2312?B?amdiRnp0UVJ3bE9aODNjYWdDV0lQQjJ2Kys2V21EVHFteGV5RWIyNkh0NjFK?=
 =?gb2312?B?VHNKR1NnejdBR21taWFmUHpmLzl0WUNiVUxwa1EwcnpKVXNVSWhDMmxReng4?=
 =?gb2312?B?a2JZUTZaR05HZ1Q4YWZNbmxvR1dZeEtFalhtREMvemtiOFRWY3hPczYwaFk4?=
 =?gb2312?B?eXZVNHBBL1JSS0ZKcWo4SHRUMUJURXdRc1pDc1R0dnJwSTVMOU5tU2NVdFFR?=
 =?gb2312?Q?YBzMRM8gWji8L5mQQU=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?WSswSkxaOG5mK2MxT3U4L2RzMStjcWtQcWVQb1JBS2I3OG5NZ3ZWTzJicmFs?=
 =?gb2312?B?ZGVvS0o3eG1rNVZRY2RrSGs4UHZ6dzFiVk1TOHRGd0hWNkVIZHdINVBqQ01X?=
 =?gb2312?B?YnNCdzl1dWxzaHo0ckM1SlZRRjFBWXA4RjlZSXoyemZuRFgvcjBNaGJEbVZy?=
 =?gb2312?B?VjVMd1g3eHZoT05IMFlNeXpUNnpjWUxxWHhEakNtelFwY3JuaFZvWjhPeng5?=
 =?gb2312?B?eFRVUEdLWWZFai9VcE1IYjA0aE9jbG5OQVNWSE0rL2lDV3VDc2E1YUdpWnlU?=
 =?gb2312?B?Vlk3N2ttellDWFdPcjQwUXpPaU9EbFZUOFZkZmVUSUhCRXBvMGszd1B6S1JX?=
 =?gb2312?B?VkhVQm1tUDJYcGdmVnBhdVp1NWttT1NxU3F5RlNoaEprUU1YbXB3NExRYjJw?=
 =?gb2312?B?cDY5Mm1PVHJGNCtoMERpZnZFdkoyMll0Z3RQNW9FeFhkYnl6enRkQmozdGla?=
 =?gb2312?B?VEdWVGlvSFEveGNFYzR1OG9nOHVtVzlpTVR2UXZsYzgwYVh3OURvd0g2STFs?=
 =?gb2312?B?N2ZIVDI0ZEFZNE5JM2N0RDYrK1JyU3M1VjBRcXpVQVV1OCttZHhDMkgwVXcx?=
 =?gb2312?B?K2wraURzTmFIWk9vVDJzRS9TbHNoOU9kdHJsNFRaelRuMFRTZ05uTnBNRDFj?=
 =?gb2312?B?dDRIRCtWOUViclJFVUFHSmpiOFNmSEM3SUlHSDBZNmg0LzJTU2JoSFpRQ1Ba?=
 =?gb2312?B?bi82RmlDS0tTRTA1Wk5BQitDUlV3RFNlcmE4b0FDdjY5QmJFT0lKZnFobkIy?=
 =?gb2312?B?azFYd3k3S2l4TE5obGpHSGcwdUY0QzRaUkdWQ085bkVhTnFKZDhmQmlKd0dK?=
 =?gb2312?B?TmVxc1ZQbTEzTWExRElJeHNrVldUeUpNQVdKNkJ4Q1VycjVpZmErbTBQM2l4?=
 =?gb2312?B?K0ZXMFozMTcxMDFxNHgyRmY1R0ltYTYzQjJnR3g2SnJWRWx2T200MW5hdnNl?=
 =?gb2312?B?ZTRSYXFoSGJCZEVQSTN4Y3NvTFpZOVM1RWFmWDlVUHRmTlRqWHFDWHNGejFq?=
 =?gb2312?B?MmFMaGNXRzcxeW5pSnBOWDM4czE2T1BqZEVyY1hhUEh4NGZLQlBpcFFRNlRX?=
 =?gb2312?B?VjRCU0pJV2VSNWYrWHAxUVh1OW16SGFLQitaQ2N4dFoxYUZYOXVuWXBjYVph?=
 =?gb2312?B?aTFKRGx1NmxWNFdPODQxZmlobWVuZ1F5bWdwSVUzbC9JREtuNlRnYUJGOXp5?=
 =?gb2312?B?ZGlFTmI5dExxenBXeVRqam0zdVBrOU51N2YrekdrT1FqTXVXNDhSQXRjeHVR?=
 =?gb2312?B?bTRtdDk2S0FjdFV6VmFLTGthWS9tT1VnVENNSmx2NzhkUWdxbENIY1B3UzV3?=
 =?gb2312?B?S0NLRzRWaTREQ1FiS05VdzBXUGgrTUx6dExrU0JhYXBLOGZJWG9ET3BpUDll?=
 =?gb2312?B?bWZaUlloTElkV3FHSjZxRGRZelJ2NGdHdUJDUFljb01pZGtaY01QL0JURnc0?=
 =?gb2312?B?RlZJemRhcVdXS2JoNlN4OFozZTlUMmFaN0doWTJPYVZXclZ1MGxjUmZPSndU?=
 =?gb2312?B?TW8xcDJQbkwvMUpkN0Zvd3E0THdEeGw5QVFhKzJ4RVM0L0t4ZFowLy9tOGpj?=
 =?gb2312?B?c3pmUmpMYnNubjU4emJTbUh1U0cvRUEzei9Ha1hVamFoQ21oRzBTYXlVdFJt?=
 =?gb2312?B?UkwyTTB5VVE4d1QxSUFPbG1ZZGdUR2psY29GVU93ajM1Y1pkeFkvYVFyNlkz?=
 =?gb2312?B?bDNDUWJRT2V0V1JSZEhGZVFJcVRvTEtQNHBrTzNIcFczQjk2UHA4bXNNVi9w?=
 =?gb2312?B?MnZrVUtLU0dodVJHS2wzZVZRWWV5WmtsU1JISEozVytKd08yb0JEVnZuTER2?=
 =?gb2312?B?VEJ3cmdyR2szMmxNQXN4cGkyZFFiR0haeThqZFlFblQvclcwTnZlVWV2UkJS?=
 =?gb2312?Q?sKlKeqDqKfckY?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 65e39943-322e-4782-0c39-08df599270ae
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 03:29:20.0024
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR20MB7242

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKc2FmZXNldGlk
X3VpZF9maWxlX3JlYWQoKSBhbmQgc2FmZXNldGlkX2dpZF9maWxlX3JlYWQoKSBwYXNzCnNhZmVz
ZXRpZF9zZXR1aWRfcnVsZXMgYW5kIHNhZmVzZXRpZF9zZXRnaWRfcnVsZXMgYnkgdmFsdWUgdG8K
c2FmZXNldGlkX2ZpbGVfcmVhZCgpIGJlZm9yZSBsb2NraW5nIHVpZF9wb2xpY3lfdXBkYXRlX2xv
Y2sgb3IKZ2lkX3BvbGljeV91cGRhdGVfbG9jay4KCldoZW4gYSByZWFkZXIgYmxvY2tzIG9uIHBv
bGljeV91cGRhdGVfbG9jaywgYSBjb25jdXJyZW50IHdyaXRlIGluCmhhbmRsZV9wb2xpY3lfdXBk
YXRlKCkgcmVwbGFjZXMgdGhlIGdsb2JhbCBwb2ludGVyIHdpdGgKcmN1X3JlcGxhY2VfcG9pbnRl
cigpIGFuZCBxdWV1ZXMgX19yZWxlYXNlX3J1bGVzZXQoKSB2aWEgY2FsbF9yY3UoKS4KQWZ0ZXIg
dGhlIFJDVSBncmFjZSBwZXJpb2QgZmluaXNoZXMsIF9fcmVsZWFzZV9ydWxlc2V0KCkgZnJlZXMK
c3RydWN0IHNldGlkX3J1bGVzZXQgYW5kIHBvbGljeV9zdHIuIFRoZSB3YWl0aW5nIHJlYWRlciB0
aGVuIGFjcXVpcmVzCnBvbGljeV91cGRhdGVfbG9jayBhbmQgcmVhZHMgZnJlZWQgbWVtb3J5IHRo
cm91Z2ggcG9sLT5wb2xpY3lfc3RyLgoKUGFzcyB0aGUgYWRkcmVzcyBvZiB0aGUgZ2xvYmFsIFJD
VSBwb2ludGVyIHRvIHNhZmVzZXRpZF9maWxlX3JlYWQoKSBhcwpzdHJ1Y3Qgc2V0aWRfcnVsZXNl
dCBfX3JjdSAqKnJ1bGVzZXQuIERlcmVmZXJlbmNlICpydWxlc2V0IGFmdGVyCmFjcXVpcmluZyBw
b2xpY3lfdXBkYXRlX2xvY2suCgpBc3Npc3RlZCBieSBBbnRpZ3Jhdml0eSBhbmQgR2VtaW5pIGZv
ciBhbmFseXNpcyBhbmQgUUVNVSBLQVNBTiB0ZXN0aW5nLgoKRml4ZXM6IDUyOTRiYWM5N2UxMiAo
IkxTTTogU2FmZVNldElEOiBBZGQgR0lEIHNlY3VyaXR5IHBvbGljeSBoYW5kbGluZyIpClNpZ25l
ZC1vZmYtYnk6IGx1bmEgbGl0ZSA8bmljb2xlYmFybmVzNjEwMkBvdXRsb29rLmNvbT4KLS0tClRl
c3RlZCBvbiBSSVNDLVYgUUVNVSB3aXRoIEtBU0FOIGFuZCBsb2NrZGVwIGVuYWJsZWQgdW5kZXIg
Y29uY3VycmVudApVSUQgYW5kIEdJRCBwb2xpY3kgcmVhZHMgYW5kIHVwZGF0ZXMuCgogc2VjdXJp
dHkvc2FmZXNldGlkL3NlY3VyaXR5ZnMuYyB8IDEzICsrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFu
Z2VkLCA5IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvc2VjdXJp
dHkvc2FmZXNldGlkL3NlY3VyaXR5ZnMuYyBiL3NlY3VyaXR5L3NhZmVzZXRpZC9zZWN1cml0eWZz
LmMKaW5kZXggYTcxZTU0ODA2Li44YzgyZmZlMDMgMTAwNjQ0Ci0tLSBhL3NlY3VyaXR5L3NhZmVz
ZXRpZC9zZWN1cml0eWZzLmMKKysrIGIvc2VjdXJpdHkvc2FmZXNldGlkL3NlY3VyaXR5ZnMuYwpA
QCAtMjY0LDE0ICsyNjQsMTcgQEAgc3RhdGljIHNzaXplX3Qgc2FmZXNldGlkX2dpZF9maWxlX3dy
aXRlKHN0cnVjdCBmaWxlICpmaWxlLAogfQogCiBzdGF0aWMgc3NpemVfdCBzYWZlc2V0aWRfZmls
ZV9yZWFkKHN0cnVjdCBmaWxlICpmaWxlLCBjaGFyIF9fdXNlciAqYnVmLAotCQkJCSAgIHNpemVf
dCBsZW4sIGxvZmZfdCAqcHBvcywgc3RydWN0IG11dGV4ICpwb2xpY3lfdXBkYXRlX2xvY2ssIHN0
cnVjdCBfX3JjdSBzZXRpZF9ydWxlc2V0KiBydWxlc2V0KQorCQkJCSAgIHNpemVfdCBsZW4sIGxv
ZmZfdCAqcHBvcywKKwkJCQkgICBzdHJ1Y3QgbXV0ZXggKnBvbGljeV91cGRhdGVfbG9jaywKKwkJ
CQkgICBzdHJ1Y3Qgc2V0aWRfcnVsZXNldCBfX3JjdSAqKnJ1bGVzZXQpCiB7CiAJc3NpemVfdCBy
ZXMgPSAwOwogCXN0cnVjdCBzZXRpZF9ydWxlc2V0ICpwb2w7CiAJY29uc3QgY2hhciAqa2J1ZjsK
IAogCW11dGV4X2xvY2socG9saWN5X3VwZGF0ZV9sb2NrKTsKLQlwb2wgPSByY3VfZGVyZWZlcmVu
Y2VfcHJvdGVjdGVkKHJ1bGVzZXQsIGxvY2tkZXBfaXNfaGVsZChwb2xpY3lfdXBkYXRlX2xvY2sp
KTsKKwlwb2wgPSByY3VfZGVyZWZlcmVuY2VfcHJvdGVjdGVkKCpydWxlc2V0LAorCQkJCQlsb2Nr
ZGVwX2lzX2hlbGQocG9saWN5X3VwZGF0ZV9sb2NrKSk7CiAJaWYgKHBvbCkgewogCQlrYnVmID0g
cG9sLT5wb2xpY3lfc3RyOwogCQlyZXMgPSBzaW1wbGVfcmVhZF9mcm9tX2J1ZmZlcihidWYsIGxl
biwgcHBvcywKQEAgLTI4NiwxNCArMjg5LDE2IEBAIHN0YXRpYyBzc2l6ZV90IHNhZmVzZXRpZF91
aWRfZmlsZV9yZWFkKHN0cnVjdCBmaWxlICpmaWxlLCBjaGFyIF9fdXNlciAqYnVmLAogCQkJCSAg
IHNpemVfdCBsZW4sIGxvZmZfdCAqcHBvcykKIHsKIAlyZXR1cm4gc2FmZXNldGlkX2ZpbGVfcmVh
ZChmaWxlLCBidWYsIGxlbiwgcHBvcywKLQkJCQkgICAmdWlkX3BvbGljeV91cGRhdGVfbG9jaywg
c2FmZXNldGlkX3NldHVpZF9ydWxlcyk7CisJCQkJICAgJnVpZF9wb2xpY3lfdXBkYXRlX2xvY2ss
CisJCQkJICAgJnNhZmVzZXRpZF9zZXR1aWRfcnVsZXMpOwogfQogCiBzdGF0aWMgc3NpemVfdCBz
YWZlc2V0aWRfZ2lkX2ZpbGVfcmVhZChzdHJ1Y3QgZmlsZSAqZmlsZSwgY2hhciBfX3VzZXIgKmJ1
ZiwKIAkJCQkgICBzaXplX3QgbGVuLCBsb2ZmX3QgKnBwb3MpCiB7CiAJcmV0dXJuIHNhZmVzZXRp
ZF9maWxlX3JlYWQoZmlsZSwgYnVmLCBsZW4sIHBwb3MsCi0JCQkJICAgJmdpZF9wb2xpY3lfdXBk
YXRlX2xvY2ssIHNhZmVzZXRpZF9zZXRnaWRfcnVsZXMpOworCQkJCSAgICZnaWRfcG9saWN5X3Vw
ZGF0ZV9sb2NrLAorCQkJCSAgICZzYWZlc2V0aWRfc2V0Z2lkX3J1bGVzKTsKIH0KIAogCgpiYXNl
LWNvbW1pdDogZTFhOTNjMTkxODMwNjc0OGE0NGNiYTkzZmRiM2FjYzBjYmZjMmM2OAo=
