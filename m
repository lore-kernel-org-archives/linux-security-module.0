Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182237;
	b=Qu0z6dCyrWgRKuanfkiLyXQnMeGWrYfq1i6LB73q34GL0riWJqttOHdA9xX6YoXStThr
	 nvqE9CgADH2046pY7156aRFMja4l7FQ/U4J8JQYfHO7fQ0ohBID4Or+6LscDHUDD7EHOz
	 TsimAmKYgufnkrS+LCv2ttS5XoNPu0e7k7iWFGssNr7BRazQvongJJ+Y8G6BURTnvxq7y
	 Y4cmBnwFfABHYjF5/M6V676eRt9Z/sw27FMk8bNf1NmOagmAvk1hp/k/34zk+W5yZKMe4
	 Qbi4QITV2C4/WVR+2cVzdCrYNBJHpVK8PuLyJQxxS7SJP/Z+HkyxEtTnMmHXhIa9xMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182237;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gsQXp+jldtVbrdWP0mjvWElEkFv49A6T2TQkRbZmi4Y=;
	b=L9wfkJLKSPWegcI8QXlq4N9+SPZjVgSE6bFSRQZzST6bgTEPhMxpIqGbQKYrUOec+97J
	 HG66kbeL2wg5SJOowgkKBmC3kSuZ+cbknntoujvHDvON+HpxPk/X3b3NNgnGi7fwdNlBb
	 tH8JAP68PHjO1zRXGEXAvWLUGtFqG89UXHgFOd72jtg4bH84JJap0+KECsBByFgUYYP2D
	 Yb5geTfAfm44aA9hfvmtoI89+1h/+YJGvPpYnHqlrQJPQP2KAYO93aSwSBPZaVSt4A4pb
	 ChqhafYBip/2MFpgTJqgTG6osrufZDmL3+DGdeEsyP/b96OLzYzr/7pKMVXc5PYH5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=EqQ0JJtN;
	arc=none smtp.remote-ip=66.163.185.153
Received: from sonic305-27.consmr.mail.ne1.yahoo.com (sonic305-27.consmr.mail.ne1.yahoo.com [66.163.185.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36954606A6A0
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 17:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36954606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=EqQ0JJtN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797182234; bh=gsQXp+jldtVbrdWP0mjvWElEkFv49A6T2TQkRbZmi4Y=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=EqQ0JJtNCJqPmQO97CPwwVC3KPbhgLjSHQtx40vRf8sWtGqWbD8o87fKY5STtAavH5w62iVK4bn
 R2torIqtw5kwvvX7ROWj8aw7iI3af+W9axHc9bFO0RVH3bqQ1qk8mx/RLI/b712L7I8LjAFgwU7Oe
 Mjr6kGzAFjL4oJsq+4Xypi+5nDs6nZXnfrdGL8Y746m2HybeB1U2S8RCggBQw4IcqHulOoxckoA1Y
 izEMcW7rkVbRWOhqxBs97b5EmBv/R7fay+Kgh1I8KRECzO5LVCDS0wmjl6BWsZSJ6xIlBaEGAVicL
 yeS1kgUujmOGaLyBCWFjGnyQFu6a7EovbkZQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797182234; bh=mMSuH8YKOyqTU4Nkc9ULN9QkQeuCVizx/3gyqt2vPki=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=HvkIksiUFEF/HTEtPavC0RLMj9O
 rm+TAbcZvY2GLXqpGvbDmnudf77xY7u9NDcT4CSHbpw5d985ho6Oi+bIKMcU3DUXXdKgGSF719Qkd
 zZiDBnN17EdF0A5UVcO6mckTl9hjsC9GXdlsBRe7T4PZM4vIlRShNwxvdX0AoD80EuNotqglnsRVK
 CFf2nuuBoH6uADPPDDc0qTVdHdv2DqG7LVqE+kuRzS309ffdPyPUyXy7Kn7Qo5tubDk7H6c3+ev4R
 YLYDvN04/5yH4PGT78HBp0DFsyD5GW55DWmkp9I15IpS/Kmq+LnUEF8oRvClXCnimX1M9+qCyUZLE
 RWHztcA==
X-YMail-OSG: 1r5df2UVM1mVI8_nKeazjVgii8KjyrrzVyJOkpr9.8U0nr9oKU.bjGPwwxDzuh.
 _4DXI9AcJfisLB8F5gmni5_0ziOexd2vzSOvH1VPC8BWq75pQyLJiy6Zrh_.CrwRJhK1k4ogyHnV
 FUEdbCh3DPF4p5SQ5oAjoPubhGwX979bs4tOLgCXr0RyHEQgR3QmMQnkTeRlIPaHRLZMkEipusc1
 EbfUmti32657SrkvnYBHXPMtcNcLnde9qCRZ80evtSsXJlMjzaFb2GuQOTA_DqEjokvcCI_yZwbR
 Zj53.s4.0aSbsH9I_jNlR7zA4LU21rk0ZbClJkwgb5wru9QT_JjFJQHzMbr7hKuyx_PrDPNx2c35
 ziP4tRfHPD5ioUtPbufQOGpx2u5szY8T6215bzMmHqrt_fvVtPHWoiG0A0RuE2sEwZh6WeNFqLis
 a2uUw2r5KVO_mrLwBeSJ53J8B_lxzVXKINC4WBOZF.6fZ3cQj_eaB2ixyVW4.WNsQ5J2Mslywjyk
 ET0DkPR5uw4bWc77CUsNexp758JqlrGxO3V.PhPoWg4iFkubvH_2wcIf3l5F.EnV2C2Wm_LtmPHu
 lb6nq99ZkSfMw_lQXA7TOl0vJd0J5DhgPChxbbVjMJw98k1VYYMNdxl7n3acPyCoHcsYiGAL9w7N
 D.pmwcN1u3h3bxUgOh2dbQpi63EUDY4thkVcjJalIjGQRCJm.DCQEHXuog9mqXBCJSdMCalwl9Rd
 4kh.Gb07olM5XjL0Y.US0x4Afe4o34tP4ZmvtdlNGdrltRjXXvvsTxxa5mVStymp3pUXVoIDF7KV
 MbIGsw8OCKACT4crbd9UK5k4Gar5soGXgeIn1V7MAKqhwE_hFNjc9QURET.eIwrJ8MRuSQm6vTca
 A6_npjhudS3v6jzLnWv36KcUmZVkVOtNxNZ_DDl6Z71DuMomvjPJV9f0.dfzYT.bZ2v93Lndy9rd
 MJRnz200WfN3fIAoXmrPkjjwPD_Sy7W_ysouFfgrDrBcZMRODI4sqVCyPqnh39YaOi6jW7IkTM3M
 ku2OfRc7kvHYpUOezfWdHuiU6yUvelWung8SkAvMh5vcUPS5_MfW4VLI.KeNctMx680EtErWP2HD
 Y6EWzF8ySZeUrjpTyDdxSIiAervTjjSwqs3XCa0m1XXtYtdxNnBtgJchloKPa473_zdgtnC_Axqv
 bzmq1BNtKkOM.UB4Bn8sgvMeXwnJekp6CZiVFduxtjYBe4pMS8W.CQm1Pw0Hon31o2zeDqzJGpy9
 bS3CKDHPztOOuSbPxvLNiPtR4Pj7iYTo.BzQwk0oJNVjj5ERTLoGuA7fpNHmstHC2r9yHMSe9da9
 i0Yarp.unFKUk2ljmnfB3vB4y01Qc1zYESAiEBPIZZC__EWhTM2tE7FXJQhE3_cFURwG08.hU691
 7AY6CHvj0vtSxkLPkvPaZiZ3fTFiRr_noNdeP8yhgMQpe9V1q9Qg4I__elsl2eljq3AeScO0zITB
 yENro6QewfKkDMrrzPWw6PygCI3eEOybpiPoFfc7ob2oHEIkoiqX_IhtPKvlPPVVHl4nENQA_N_c
 xhY5ZgYU78qapKVt0baZKN2CaliCnYLsv0_B_HDiUBlwuN7ONInPvUbOmxIF0yIR0lzmH46xaj5X
 FqPYblohnnONRYmTzZzFytJQflPBnet8fnAYqWa_WXpFEkNyFcHTHkQum6wmxObbCPklzpdQOgAw
 dnn5cIU8fsYgnJiL8gc7_wPssbtyWX2Xt4eeV1ZMHYJM9J3iVAc.Qp8UL9SAb3VbNcIRW6QaJZ2D
 9UzD7zhP.poL2SqqB.IU1tGSHlzpd_WLWS9EH2xPFP1yOhJ17.f3HJqVnkh_7WSf4.w1WcKBGf2x
 ADPyNby9fjCjPeDZpFRuFe3FIJs3xTuLU.kt4eHnhl6qPoVN8RGEtuaeyduk7CqHONujibaVC1zK
 CjJEcHTOPqrFREEBMDZQp_SGBNgG_rlk16GfwqYpKZ71rjASWkDT2vYuebAOUGnryrh8PyKAWMhG
 JuWZXA3sBHMQ0cog__tQaGqjsGPRk0pQTP1WkhTwvKKilXkOBG4MnCzcwIsN7xcVqkX.49HnVadt
 3lxxlo.uenvP0ALY7VqZkuLdTu0j7JjQuyBJ.J7d3jW8iTi2OsxI4XCsWbjbRvbeiqXFr_m_4o4t
 GgixnXlyza6CHmjXzHnQO6yQe.FnAPDHW9W4mei_WWzHcsr539I4mExg1WGTxBq.k6DlDdd9ZSG4
 QqXZt1QnpM02iooamRk_K4fH91FZ3RNkiKxMHL5R2hRkrNptHZlqTLnv4E4yb7aYTHIbm9Jiw5rM
 s_vX3wQ5Rqw--
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: e12510d2-ce56-4bf4-b90d-f8887fd85de8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 17:17:14 +0000
Received: by hermes--production-gq1-7c58b65db6-ct9fj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 6addbdd7976d90a10fd62eb06d6bfea2;
          Sun, 13 Dec 2026 17:17:09 +0000 (UTC)
Message-ID: <773593c5-8a42-4836-93ef-ec0f0a584a6e@schaufler-ca.com>
Date: Sun, 13 Dec 2026 09:17:06 -0800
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
Subject: Re: [PATCH net-next v5 15/16] netlabel: cipso: introduce CONFIG_CIPSO
 to decouple IPv4 dependency
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Paul Moore <paul@paul-moore.com>,
 Willem de Bruijn <willemb@google.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Florian Westphal <fw@strlen.de>,
 Ard Biesheuvel <ardb@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Eric Biggers <ebiggers@kernel.org>, Amery Hung <ameryhung@gmail.com>,
 Tim Fuechsel <t.fuechsel@gmx.de>, Kuniyuki Iwashima <kuniyu@google.com>,
 Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>,
 Yingjie Wang <1075151112@qq.com>, Wyatt Feng <bronzed_45_vested@icloud.com>,
 Joel Granados <joel.granados@kernel.org>, Yung Chih Su
 <yuuchihsu@gmail.com>, linux-security-module@vger.kernel.org,
 Casey Schaufler <casey@schaufler-ca.com>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-16-fmancera@suse.de>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <20261213142444.4623-16-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/13/2026 6:24 AM, Fernando Fernandez Mancera wrote:
> Currently, the Commercial IP Security Option (CIPSO) is unconditionally
> tied to CONFIG_NETLABEL. Because CIPSO is inherently an IPv4 protocol
> feature, this creates a transitive dependency where subsystems relying on
> NetLabel (such as Smack) are forced to depend on CONFIG_IPV4, even if
> the user only wants to utilize IPv6/CALIPSO.
>
> This patch introduces a new CONFIG_CIPSO boolean that is automatically
> enabled only when both NETLABEL and IPV4 are selected. It abstracts the
> CIPSO-specific Makefile targets, sysctls, and kernel APIs behind this
> new config.
>
> By safely stubbing out the CIPSO netlabel_kapi functions to return
> -ENOSYS when disabled, this allows NetLabel and Smack to be successfully
> built and used on IPv6-only kernels.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>

For the Smack changes, assuming they have been tested:
Acked-by: Casey Schaufler <casey@schaufler-ca.com>

> ---
>  include/net/cipso_ipv4.h         | 18 +++++++++++-------
>  net/Kconfig                      |  3 ---
>  net/ipv4/Makefile                |  2 +-
>  net/ipv4/sysctl_net_ipv4.c       |  4 ++--
>  net/netlabel/Kconfig             |  4 ++++
>  net/netlabel/Makefile            |  2 +-
>  net/netlabel/netlabel_cipso_v4.h |  7 +++++++
>  net/netlabel/netlabel_kapi.c     |  3 +++
>  net/netlabel/netlabel_mgmt.c     |  3 ++-
>  security/smack/Kconfig           |  1 -
>  10 files changed, 31 insertions(+), 16 deletions(-)
>
> diff --git a/include/net/cipso_ipv4.h b/include/net/cipso_ipv4.h
> index b41672221797..8b972d2d35f1 100644
> --- a/include/net/cipso_ipv4.h
> +++ b/include/net/cipso_ipv4.h
> @@ -100,7 +100,7 @@ struct cipso_v4_std_map_tbl {
>   * Sysctl Variables
>   */
>  
> -#ifdef CONFIG_NETLABEL
> +#ifdef CONFIG_CIPSO
>  extern int cipso_v4_cache_enabled;
>  extern int cipso_v4_cache_bucketsize;
>  extern int cipso_v4_rbm_optfmt;
> @@ -111,7 +111,7 @@ extern int cipso_v4_rbm_strictvalid;
>   * DOI List Functions
>   */
>  
> -#ifdef CONFIG_NETLABEL
> +#ifdef CONFIG_CIPSO
>  int cipso_v4_doi_add(struct cipso_v4_doi *doi_def,
>  		     struct netlbl_audit *audit_info);
>  void cipso_v4_doi_free(struct cipso_v4_doi *doi_def);
> @@ -144,19 +144,23 @@ static inline struct cipso_v4_doi *cipso_v4_doi_getdef(u32 doi)
>  	return NULL;
>  }
>  
> +static inline void cipso_v4_doi_putdef(struct cipso_v4_doi *doi_def)
> +{
> +}
> +
>  static inline int cipso_v4_doi_walk(u32 *skip_cnt,
>  		     int (*callback) (struct cipso_v4_doi *doi_def, void *arg),
>  		     void *cb_arg)
>  {
>  	return 0;
>  }
> -#endif /* CONFIG_NETLABEL */
> +#endif /* CONFIG_CIPSO */
>  
>  /*
>   * Label Mapping Cache Functions
>   */
>  
> -#ifdef CONFIG_NETLABEL
> +#ifdef CONFIG_CIPSO
>  void cipso_v4_cache_invalidate(void);
>  int cipso_v4_cache_add(const unsigned char *cipso_ptr,
>  		       const struct netlbl_lsm_secattr *secattr);
> @@ -171,13 +175,13 @@ static inline int cipso_v4_cache_add(const unsigned char *cipso_ptr,
>  {
>  	return 0;
>  }
> -#endif /* CONFIG_NETLABEL */
> +#endif /* CONFIG_CIPSO */
>  
>  /*
>   * Protocol Handling Functions
>   */
>  
> -#ifdef CONFIG_NETLABEL
> +#ifdef CONFIG_CIPSO
>  void cipso_v4_error(struct sk_buff *skb, int error, u32 gateway);
>  int cipso_v4_getattr(const unsigned char *cipso,
>  		     struct netlbl_lsm_secattr *secattr);
> @@ -304,6 +308,6 @@ static inline int cipso_v4_validate(const struct sk_buff *skb,
>  	return err_offset;
>  
>  }
> -#endif /* CONFIG_NETLABEL */
> +#endif /* CONFIG_CIPSO */
>  
>  #endif /* _CIPSO_IPV4_H */
> diff --git a/net/Kconfig b/net/Kconfig
> index 6f65a45e905d..a015f7a6a8f8 100644
> --- a/net/Kconfig
> +++ b/net/Kconfig
> @@ -136,10 +136,7 @@ if INET
>  source "net/ipv4/Kconfig"
>  source "net/ipv6/Kconfig"
>  source "net/mptcp/Kconfig"
> -
> -if IPV4
>  source "net/netlabel/Kconfig"
> -endif # if IPV4
>  
>  endif # if INET
>  
> diff --git a/net/ipv4/Makefile b/net/ipv4/Makefile
> index 003ad176d6ee..3b6bf940c0b6 100644
> --- a/net/ipv4/Makefile
> +++ b/net/ipv4/Makefile
> @@ -63,7 +63,7 @@ obj-$(CONFIG_TCP_CONG_YEAH) += tcp_yeah.o
>  obj-$(CONFIG_TCP_CONG_ILLINOIS) += tcp_illinois.o
>  obj-$(CONFIG_NET_SOCK_MSG) += tcp_bpf.o
>  obj-$(CONFIG_BPF_SYSCALL) += udp_bpf.o
> -obj-$(CONFIG_NETLABEL) += cipso_ipv4.o
> +obj-$(CONFIG_CIPSO) += cipso_ipv4.o
>  
>  obj-$(CONFIG_XFRM) += xfrm4_policy.o xfrm4_state.o xfrm4_input.o \
>  		      xfrm4_output.o xfrm4_protocol.o
> diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
> index 2659b062eb6f..e661d953b2da 100644
> --- a/net/ipv4/sysctl_net_ipv4.c
> +++ b/net/ipv4/sysctl_net_ipv4.c
> @@ -574,7 +574,7 @@ static struct ctl_table ipv4_table[] = {
>  		.mode		= 0644,
>  		.proc_handler	= proc_dointvec
>  	},
> -#ifdef CONFIG_NETLABEL
> +#ifdef CONFIG_CIPSO
>  	{
>  		.procname	= "cipso_cache_enable",
>  		.data		= &cipso_v4_cache_enabled,
> @@ -603,7 +603,7 @@ static struct ctl_table ipv4_table[] = {
>  		.mode		= 0644,
>  		.proc_handler	= proc_dointvec,
>  	},
> -#endif /* CONFIG_NETLABEL */
> +#endif /* CONFIG_CIPSO */
>  	{
>  		.procname	= "tcp_available_ulp",
>  		.maxlen		= TCP_ULP_BUF_MAX,
> diff --git a/net/netlabel/Kconfig b/net/netlabel/Kconfig
> index 4383ac29693e..bcc27196d5bd 100644
> --- a/net/netlabel/Kconfig
> +++ b/net/netlabel/Kconfig
> @@ -17,3 +17,7 @@ config NETLABEL
>  	   * https://github.com/netlabel/netlabel_tools
>  
>  	  If you are unsure, say N.
> +
> +config CIPSO
> +	def_bool y
> +	depends on NETLABEL && IPV4
> diff --git a/net/netlabel/Makefile b/net/netlabel/Makefile
> index 5a46381a64e7..8afc1bf00424 100644
> --- a/net/netlabel/Makefile
> +++ b/net/netlabel/Makefile
> @@ -12,5 +12,5 @@ obj-y	+= netlabel_mgmt.o
>  
>  # protocol modules
>  obj-y	+= netlabel_unlabeled.o
> -obj-y	+= netlabel_cipso_v4.o
> +obj-$(CONFIG_CIPSO) += netlabel_cipso_v4.o
>  obj-$(subst m,y,$(CONFIG_IPV6)) += netlabel_calipso.o
> diff --git a/net/netlabel/netlabel_cipso_v4.h b/net/netlabel/netlabel_cipso_v4.h
> index 9518ab56ec98..fb718f86bcbd 100644
> --- a/net/netlabel/netlabel_cipso_v4.h
> +++ b/net/netlabel/netlabel_cipso_v4.h
> @@ -147,6 +147,13 @@ enum {
>  #define NLBL_CIPSOV4_A_MAX (__NLBL_CIPSOV4_A_MAX - 1)
>  
>  /* NetLabel protocol functions */
> +#if IS_ENABLED(CONFIG_CIPSO)
>  int netlbl_cipsov4_genl_init(void);
> +#else
> +static inline int netlbl_cipsov4_genl_init(void)
> +{
> +	return 0;
> +}
> +#endif
>  
>  #endif
> diff --git a/net/netlabel/netlabel_kapi.c b/net/netlabel/netlabel_kapi.c
> index c0eddb6afef3..cb0eedb457af 100644
> --- a/net/netlabel/netlabel_kapi.c
> +++ b/net/netlabel/netlabel_kapi.c
> @@ -332,6 +332,9 @@ int netlbl_cfg_cipsov4_map_add(u32 doi,
>  	struct netlbl_domaddr_map *addrmap = NULL;
>  	struct netlbl_domaddr4_map *addrinfo = NULL;
>  
> +	if (!IS_ENABLED(CONFIG_CIPSO))
> +		return -ENOSYS;
> +
>  	doi_def = cipso_v4_doi_getdef(doi);
>  	if (doi_def == NULL)
>  		return -ENOENT;
> diff --git a/net/netlabel/netlabel_mgmt.c b/net/netlabel/netlabel_mgmt.c
> index 3e89c3b3a1a4..efadfe31667b 100644
> --- a/net/netlabel/netlabel_mgmt.c
> +++ b/net/netlabel/netlabel_mgmt.c
> @@ -689,7 +689,8 @@ static int netlbl_mgmt_protocols(struct sk_buff *skb,
>  		protos_sent++;
>  	}
>  	if (protos_sent == 1) {
> -		if (netlbl_mgmt_protocols_cb(skb,
> +		if (IS_ENABLED(CONFIG_CIPSO) &&
> +		    netlbl_mgmt_protocols_cb(skb,
>  					     cb,
>  					     NETLBL_NLTYPE_CIPSOV4) < 0)
>  			goto protocols_return;
> diff --git a/security/smack/Kconfig b/security/smack/Kconfig
> index b4e6d0168bd1..5a8dfad469c3 100644
> --- a/security/smack/Kconfig
> +++ b/security/smack/Kconfig
> @@ -3,7 +3,6 @@ config SECURITY_SMACK
>  	bool "Simplified Mandatory Access Control Kernel Support"
>  	depends on NET
>  	depends on INET
> -	depends on IPV4
>  	depends on SECURITY
>  	select NETLABEL
>  	select SECURITY_NETWORK
