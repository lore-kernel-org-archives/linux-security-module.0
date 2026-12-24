Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076408;
	b=IzANWk6vNUKVjKfUKjNRNkfNX/Y7ut9BTPvzSn/AFYj3DEq+5SEBdfjwOpFV/HNBQvJ2
	 nq/Rsnox18oZ+l2pUMJvjWQ+X/DsBFxvsejvgtnbpGebdMHDZI3RaG/VNf1cTBtos696c
	 oJ4JhAos7ZkCNWsEp+bVN/21tYEmVowfL0ziNN5gP5Z9PCqqXqeqW2GBTxzFCMg7VelJK
	 thDGQcAAVZHGxTnv+ox/OWeBhwZDA2NoQyZ0rLIajsAOFAgJ1MAFitvCFcrmknr0AQDhy
	 pg0PlCC4UmvvrDeDDpxWAQ/v29s5rNqtRRBYTfhJrPjs1+WeAj7+sfhRiZ3fgTAoZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pWua+AgmW4iRxTpFSfgGHj2fWmjbS+ThMGMCv3Xt65U=;
	b=iEweyjWqh9CI+7/06VQ2aGBpPmYwaN/ejo8+sCugkgU3di5ImX6uYGtBZolNv9OJO6zo
	 LLe9w/1q60DaFa1uYMFvpXaRWDad2MXI6TTupq/zbhUX7X8l/uqTfYbZYNuPL+c2VmPnK
	 2IDGZ+cQ1Z6jFKkj4+ZizQR+TON5PLAfsBrdjauKMymvGqPM1s/eCUhdUPe52KfWpKIyn
	 u39vVHVDC/vdGdOzExEQD2rFIsoXvRpnoYNfB7X5OuPLCUYfg69woYcOAsw44VDBdkL9e
	 oFqOUoI6g4m+q7+/OJI/KTVBY3yP3rH0FNsZuFv5Q/XNnbsxbCDb0GTIfGaErnhuTnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nGSBhM/5";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F83E606A31A;
	Thu, 24 Dec 2026 01:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F83E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nGSBhM/5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798076406; x=1829612406;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=pWua+AgmW4iRxTpFSfgGHj2fWmjbS+ThMGMCv3Xt65U=;
  b=nGSBhM/5uOZdTZXLG/hei+b0NkZXuzqY2TVlOFVvhgDeHzYhqroV+Lmc
   EI8vQmRrhgwiLI0wNzC31KCEm9/PiGao8tfKXwf1rAiH7MYRKCeryrC5s
   KxTrz7BLpy2OFGuiB5IsI/TJLp3grNS8YY5jv/AxkXm24CkVS+JWNtMHi
   aZKdbXpiNz48zadolLc2bLVRjdNDS2YYEZUbX7mlVN7F+Wi7yMYvuu5N9
   P2Kpdf1gC6pBEw/oojrCEGM9JuqOq2hhMoSvs+loZD8/rV830bEeLNxVJ
   pUQ5caqEmG7GCJwgrGvTHOoMUSvQVGRD3a7vqKWmU+2LLR51hhaSxKwyB
   w==;
X-CSE-ConnectionGUID: KuVVlY1ORgu9UVkc/nXAvw==
X-CSE-MsgGUID: NNRK6lflT+6Ib9Ljxpr3YA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7155307"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7155307"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 17:40:05 -0800
X-CSE-ConnectionGUID: hG5sF0q2TS+mXYHH9Z2hQg==
X-CSE-MsgGUID: SsImFyb0RCGqaWub2h3LdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21141475"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 17:40:00 -0800
Date: Thu, 24 Dec 2026 09:39:57 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Beomseok Kim <dilddream31@gmail.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com,
	Eric Dumazet <edumazet@kernel.org>,
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org,
	mic@digikod.net, Beomseok Kim <dilddream31@gmail.com>,
	Matthieu Buffet <matthieu@buffet.re>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	yi1.lai@intel.com
Subject: Re: [PATCH v1 1/2] landlock: Add socket_autobind LSM hook to fix UDP
 autobind race
Message-ID: <20261224091950.ba2f46a4-lkp@intel.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213014811.637568-2-dilddream31@gmail.com>


Hello,

kernel test robot noticed "kselftests.landlock.net_test.trace_net_address.ipv6_udp_autobind.deny_access_net.fail" on:

commit: 3100fdd87a97897561618e6683e51f451908d8d2 ("[PATCH v1 1/2] landlock: Add socket_autobind LSM hook to fix UDP autobind race")
url: https://github.com/intel-lab-lkp/linux/commits/Beomseok-Kim/landlock-Add-socket_autobind-LSM-hook-to-fix-UDP-autobind-race/20261213-104809
base: https://git.kernel.org/cgit/linux/kernel/git/shuah/linux-kselftest.git next
patch link: https://lore.kernel.org/all/20261213014811.637568-2-dilddream31@gmail.com/
patch subject: [PATCH v1 1/2] landlock: Add socket_autobind LSM hook to fix UDP autobind race

in testcase: kselftests
version: kselftests-x86_64-0c96cc29d540-1_20261216
with following parameters:

	group: landlock


config: x86_64-rhel-9.4-kselftests
compiler: gcc-14
test machine: 4 threads Intel(R) Xeon(R) CPU E3-1225 v5 @ 3.30GHz (Skylake) with 16G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261224091950.ba2f46a4-lkp@intel.com


# timeout set to 300
# selftests: landlock: net_test
# TAP version 13
# 1..294
# # Starting 294 tests from 62 test cases.
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.bind ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.bind
# ok 1 protocol.no_sandbox_with_ipv4_tcp1.bind
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.connect ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.connect
# ok 2 protocol.no_sandbox_with_ipv4_tcp1.connect
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.bind_unspec
# ok 3 protocol.no_sandbox_with_ipv4_tcp1.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.connect_unspec
# ok 4 protocol.no_sandbox_with_ipv4_tcp1.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.tcp_fastopen
# ok 5 protocol.no_sandbox_with_ipv4_tcp1.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.sendmsg_stream
# ok 6 protocol.no_sandbox_with_ipv4_tcp1.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.sendmsg_dgram
# ok 7 protocol.no_sandbox_with_ipv4_tcp1.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv4_tcp1.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp1.sendmsg_unspec
# ok 8 protocol.no_sandbox_with_ipv4_tcp1.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.bind ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.bind
# ok 9 protocol.no_sandbox_with_ipv4_tcp2.bind
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.connect ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.connect
# ok 10 protocol.no_sandbox_with_ipv4_tcp2.connect
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.bind_unspec
# ok 11 protocol.no_sandbox_with_ipv4_tcp2.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.connect_unspec
# ok 12 protocol.no_sandbox_with_ipv4_tcp2.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.tcp_fastopen
# ok 13 protocol.no_sandbox_with_ipv4_tcp2.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.sendmsg_stream
# ok 14 protocol.no_sandbox_with_ipv4_tcp2.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.sendmsg_dgram
# ok 15 protocol.no_sandbox_with_ipv4_tcp2.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv4_tcp2.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_tcp2.sendmsg_unspec
# ok 16 protocol.no_sandbox_with_ipv4_tcp2.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.bind ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.bind
# ok 17 protocol.no_sandbox_with_ipv4_mptcp.bind
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.connect ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.connect
# ok 18 protocol.no_sandbox_with_ipv4_mptcp.connect
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.bind_unspec
# ok 19 protocol.no_sandbox_with_ipv4_mptcp.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.connect_unspec
# ok 20 protocol.no_sandbox_with_ipv4_mptcp.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.tcp_fastopen
# ok 21 protocol.no_sandbox_with_ipv4_mptcp.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.sendmsg_stream
# ok 22 protocol.no_sandbox_with_ipv4_mptcp.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.sendmsg_dgram
# ok 23 protocol.no_sandbox_with_ipv4_mptcp.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv4_mptcp.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_mptcp.sendmsg_unspec
# ok 24 protocol.no_sandbox_with_ipv4_mptcp.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.bind ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.bind
# ok 25 protocol.no_sandbox_with_ipv6_tcp1.bind
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.connect ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.connect
# ok 26 protocol.no_sandbox_with_ipv6_tcp1.connect
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.bind_unspec
# ok 27 protocol.no_sandbox_with_ipv6_tcp1.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.connect_unspec
# ok 28 protocol.no_sandbox_with_ipv6_tcp1.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.tcp_fastopen
# ok 29 protocol.no_sandbox_with_ipv6_tcp1.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.sendmsg_stream
# ok 30 protocol.no_sandbox_with_ipv6_tcp1.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.sendmsg_dgram
# ok 31 protocol.no_sandbox_with_ipv6_tcp1.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv6_tcp1.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp1.sendmsg_unspec
# ok 32 protocol.no_sandbox_with_ipv6_tcp1.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.bind ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.bind
# ok 33 protocol.no_sandbox_with_ipv6_tcp2.bind
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.connect ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.connect
# ok 34 protocol.no_sandbox_with_ipv6_tcp2.connect
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.bind_unspec
# ok 35 protocol.no_sandbox_with_ipv6_tcp2.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.connect_unspec
# ok 36 protocol.no_sandbox_with_ipv6_tcp2.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.tcp_fastopen
# ok 37 protocol.no_sandbox_with_ipv6_tcp2.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.sendmsg_stream
# ok 38 protocol.no_sandbox_with_ipv6_tcp2.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.sendmsg_dgram
# ok 39 protocol.no_sandbox_with_ipv6_tcp2.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv6_tcp2.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_tcp2.sendmsg_unspec
# ok 40 protocol.no_sandbox_with_ipv6_tcp2.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.bind ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.bind
# ok 41 protocol.no_sandbox_with_ipv6_mptcp.bind
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.connect ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.connect
# ok 42 protocol.no_sandbox_with_ipv6_mptcp.connect
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.bind_unspec
# ok 43 protocol.no_sandbox_with_ipv6_mptcp.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.connect_unspec
# ok 44 protocol.no_sandbox_with_ipv6_mptcp.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.tcp_fastopen
# ok 45 protocol.no_sandbox_with_ipv6_mptcp.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.sendmsg_stream
# ok 46 protocol.no_sandbox_with_ipv6_mptcp.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.sendmsg_dgram
# ok 47 protocol.no_sandbox_with_ipv6_mptcp.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv6_mptcp.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_mptcp.sendmsg_unspec
# ok 48 protocol.no_sandbox_with_ipv6_mptcp.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_udp.bind ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.bind
# ok 49 protocol.no_sandbox_with_ipv4_udp.bind
# #  RUN           protocol.no_sandbox_with_ipv4_udp.connect ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.connect
# ok 50 protocol.no_sandbox_with_ipv4_udp.connect
# #  RUN           protocol.no_sandbox_with_ipv4_udp.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.bind_unspec
# ok 51 protocol.no_sandbox_with_ipv4_udp.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_udp.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.connect_unspec
# ok 52 protocol.no_sandbox_with_ipv4_udp.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv4_udp.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.tcp_fastopen
# ok 53 protocol.no_sandbox_with_ipv4_udp.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv4_udp.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.sendmsg_stream
# ok 54 protocol.no_sandbox_with_ipv4_udp.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv4_udp.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.sendmsg_dgram
# ok 55 protocol.no_sandbox_with_ipv4_udp.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv4_udp.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv4_udp.sendmsg_unspec
# ok 56 protocol.no_sandbox_with_ipv4_udp.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_udp.bind ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.bind
# ok 57 protocol.no_sandbox_with_ipv6_udp.bind
# #  RUN           protocol.no_sandbox_with_ipv6_udp.connect ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.connect
# ok 58 protocol.no_sandbox_with_ipv6_udp.connect
# #  RUN           protocol.no_sandbox_with_ipv6_udp.bind_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.bind_unspec
# ok 59 protocol.no_sandbox_with_ipv6_udp.bind_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_udp.connect_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.connect_unspec
# ok 60 protocol.no_sandbox_with_ipv6_udp.connect_unspec
# #  RUN           protocol.no_sandbox_with_ipv6_udp.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.tcp_fastopen
# ok 61 protocol.no_sandbox_with_ipv6_udp.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_ipv6_udp.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.sendmsg_stream
# ok 62 protocol.no_sandbox_with_ipv6_udp.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_ipv6_udp.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.sendmsg_dgram
# ok 63 protocol.no_sandbox_with_ipv6_udp.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_ipv6_udp.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_ipv6_udp.sendmsg_unspec
# ok 64 protocol.no_sandbox_with_ipv6_udp.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_unix_stream.bind ...
# #            OK  protocol.no_sandbox_with_unix_stream.bind
# ok 65 protocol.no_sandbox_with_unix_stream.bind
# #  RUN           protocol.no_sandbox_with_unix_stream.connect ...
# #            OK  protocol.no_sandbox_with_unix_stream.connect
# ok 66 protocol.no_sandbox_with_unix_stream.connect
# #  RUN           protocol.no_sandbox_with_unix_stream.bind_unspec ...
# #            OK  protocol.no_sandbox_with_unix_stream.bind_unspec
# ok 67 protocol.no_sandbox_with_unix_stream.bind_unspec
# #  RUN           protocol.no_sandbox_with_unix_stream.connect_unspec ...
# #            OK  protocol.no_sandbox_with_unix_stream.connect_unspec
# ok 68 protocol.no_sandbox_with_unix_stream.connect_unspec
# #  RUN           protocol.no_sandbox_with_unix_stream.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_unix_stream.tcp_fastopen
# ok 69 protocol.no_sandbox_with_unix_stream.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_unix_stream.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_unix_stream.sendmsg_stream
# ok 70 protocol.no_sandbox_with_unix_stream.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_unix_stream.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_unix_stream.sendmsg_dgram
# ok 71 protocol.no_sandbox_with_unix_stream.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_unix_stream.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_unix_stream.sendmsg_unspec
# ok 72 protocol.no_sandbox_with_unix_stream.sendmsg_unspec
# #  RUN           protocol.no_sandbox_with_unix_datagram.bind ...
# #            OK  protocol.no_sandbox_with_unix_datagram.bind
# ok 73 protocol.no_sandbox_with_unix_datagram.bind
# #  RUN           protocol.no_sandbox_with_unix_datagram.connect ...
# #            OK  protocol.no_sandbox_with_unix_datagram.connect
# ok 74 protocol.no_sandbox_with_unix_datagram.connect
# #  RUN           protocol.no_sandbox_with_unix_datagram.bind_unspec ...
# #            OK  protocol.no_sandbox_with_unix_datagram.bind_unspec
# ok 75 protocol.no_sandbox_with_unix_datagram.bind_unspec
# #  RUN           protocol.no_sandbox_with_unix_datagram.connect_unspec ...
# #            OK  protocol.no_sandbox_with_unix_datagram.connect_unspec
# ok 76 protocol.no_sandbox_with_unix_datagram.connect_unspec
# #  RUN           protocol.no_sandbox_with_unix_datagram.tcp_fastopen ...
# #            OK  protocol.no_sandbox_with_unix_datagram.tcp_fastopen
# ok 77 protocol.no_sandbox_with_unix_datagram.tcp_fastopen
# #  RUN           protocol.no_sandbox_with_unix_datagram.sendmsg_stream ...
# #            OK  protocol.no_sandbox_with_unix_datagram.sendmsg_stream
# ok 78 protocol.no_sandbox_with_unix_datagram.sendmsg_stream
# #  RUN           protocol.no_sandbox_with_unix_datagram.sendmsg_dgram ...
# #            OK  protocol.no_sandbox_with_unix_datagram.sendmsg_dgram
# ok 79 protocol.no_sandbox_with_unix_datagram.sendmsg_dgram
# #  RUN           protocol.no_sandbox_with_unix_datagram.sendmsg_unspec ...
# #            OK  protocol.no_sandbox_with_unix_datagram.sendmsg_unspec
# ok 80 protocol.no_sandbox_with_unix_datagram.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.bind
# ok 81 protocol.tcp_sandbox_with_ipv4_tcp1.bind
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.connect
# ok 82 protocol.tcp_sandbox_with_ipv4_tcp1.connect
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.bind_unspec
# ok 83 protocol.tcp_sandbox_with_ipv4_tcp1.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.connect_unspec
# ok 84 protocol.tcp_sandbox_with_ipv4_tcp1.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.tcp_fastopen
# ok 85 protocol.tcp_sandbox_with_ipv4_tcp1.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_stream
# ok 86 protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_dgram
# ok 87 protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_unspec
# ok 88 protocol.tcp_sandbox_with_ipv4_tcp1.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.bind
# ok 89 protocol.tcp_sandbox_with_ipv4_tcp2.bind
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.connect
# ok 90 protocol.tcp_sandbox_with_ipv4_tcp2.connect
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.bind_unspec
# ok 91 protocol.tcp_sandbox_with_ipv4_tcp2.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.connect_unspec
# ok 92 protocol.tcp_sandbox_with_ipv4_tcp2.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.tcp_fastopen
# ok 93 protocol.tcp_sandbox_with_ipv4_tcp2.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_stream
# ok 94 protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_dgram
# ok 95 protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_unspec
# ok 96 protocol.tcp_sandbox_with_ipv4_tcp2.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.bind
# ok 97 protocol.tcp_sandbox_with_ipv4_mptcp.bind
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.connect
# ok 98 protocol.tcp_sandbox_with_ipv4_mptcp.connect
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.bind_unspec
# ok 99 protocol.tcp_sandbox_with_ipv4_mptcp.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.connect_unspec
# ok 100 protocol.tcp_sandbox_with_ipv4_mptcp.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.tcp_fastopen
# ok 101 protocol.tcp_sandbox_with_ipv4_mptcp.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_stream
# ok 102 protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_dgram
# ok 103 protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_unspec
# ok 104 protocol.tcp_sandbox_with_ipv4_mptcp.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.bind
# ok 105 protocol.tcp_sandbox_with_ipv6_tcp1.bind
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.connect
# ok 106 protocol.tcp_sandbox_with_ipv6_tcp1.connect
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.bind_unspec
# ok 107 protocol.tcp_sandbox_with_ipv6_tcp1.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.connect_unspec
# ok 108 protocol.tcp_sandbox_with_ipv6_tcp1.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.tcp_fastopen
# ok 109 protocol.tcp_sandbox_with_ipv6_tcp1.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_stream
# ok 110 protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_dgram
# ok 111 protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_unspec
# ok 112 protocol.tcp_sandbox_with_ipv6_tcp1.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.bind
# ok 113 protocol.tcp_sandbox_with_ipv6_tcp2.bind
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.connect
# ok 114 protocol.tcp_sandbox_with_ipv6_tcp2.connect
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.bind_unspec
# ok 115 protocol.tcp_sandbox_with_ipv6_tcp2.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.connect_unspec
# ok 116 protocol.tcp_sandbox_with_ipv6_tcp2.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.tcp_fastopen
# ok 117 protocol.tcp_sandbox_with_ipv6_tcp2.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_stream
# ok 118 protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_dgram
# ok 119 protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_unspec
# ok 120 protocol.tcp_sandbox_with_ipv6_tcp2.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.bind
# ok 121 protocol.tcp_sandbox_with_ipv6_mptcp.bind
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.connect
# ok 122 protocol.tcp_sandbox_with_ipv6_mptcp.connect
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.bind_unspec
# ok 123 protocol.tcp_sandbox_with_ipv6_mptcp.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.connect_unspec
# ok 124 protocol.tcp_sandbox_with_ipv6_mptcp.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.tcp_fastopen
# ok 125 protocol.tcp_sandbox_with_ipv6_mptcp.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_stream
# ok 126 protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_dgram
# ok 127 protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_unspec
# ok 128 protocol.tcp_sandbox_with_ipv6_mptcp.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.bind
# ok 129 protocol.tcp_sandbox_with_ipv4_udp.bind
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.connect
# ok 130 protocol.tcp_sandbox_with_ipv4_udp.connect
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.bind_unspec
# ok 131 protocol.tcp_sandbox_with_ipv4_udp.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.connect_unspec
# ok 132 protocol.tcp_sandbox_with_ipv4_udp.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.tcp_fastopen
# ok 133 protocol.tcp_sandbox_with_ipv4_udp.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.sendmsg_stream
# ok 134 protocol.tcp_sandbox_with_ipv4_udp.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.sendmsg_dgram
# ok 135 protocol.tcp_sandbox_with_ipv4_udp.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv4_udp.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv4_udp.sendmsg_unspec
# ok 136 protocol.tcp_sandbox_with_ipv4_udp.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.bind ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.bind
# ok 137 protocol.tcp_sandbox_with_ipv6_udp.bind
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.connect ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.connect
# ok 138 protocol.tcp_sandbox_with_ipv6_udp.connect
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.bind_unspec
# ok 139 protocol.tcp_sandbox_with_ipv6_udp.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.connect_unspec
# ok 140 protocol.tcp_sandbox_with_ipv6_udp.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.tcp_fastopen
# ok 141 protocol.tcp_sandbox_with_ipv6_udp.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.sendmsg_stream
# ok 142 protocol.tcp_sandbox_with_ipv6_udp.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.sendmsg_dgram
# ok 143 protocol.tcp_sandbox_with_ipv6_udp.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_ipv6_udp.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_ipv6_udp.sendmsg_unspec
# ok 144 protocol.tcp_sandbox_with_ipv6_udp.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_unix_stream.bind ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.bind
# ok 145 protocol.tcp_sandbox_with_unix_stream.bind
# #  RUN           protocol.tcp_sandbox_with_unix_stream.connect ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.connect
# ok 146 protocol.tcp_sandbox_with_unix_stream.connect
# #  RUN           protocol.tcp_sandbox_with_unix_stream.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.bind_unspec
# ok 147 protocol.tcp_sandbox_with_unix_stream.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_unix_stream.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.connect_unspec
# ok 148 protocol.tcp_sandbox_with_unix_stream.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_unix_stream.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.tcp_fastopen
# ok 149 protocol.tcp_sandbox_with_unix_stream.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_unix_stream.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.sendmsg_stream
# ok 150 protocol.tcp_sandbox_with_unix_stream.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_unix_stream.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.sendmsg_dgram
# ok 151 protocol.tcp_sandbox_with_unix_stream.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_unix_stream.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_unix_stream.sendmsg_unspec
# ok 152 protocol.tcp_sandbox_with_unix_stream.sendmsg_unspec
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.bind ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.bind
# ok 153 protocol.tcp_sandbox_with_unix_datagram.bind
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.connect ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.connect
# ok 154 protocol.tcp_sandbox_with_unix_datagram.connect
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.bind_unspec ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.bind_unspec
# ok 155 protocol.tcp_sandbox_with_unix_datagram.bind_unspec
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.connect_unspec ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.connect_unspec
# ok 156 protocol.tcp_sandbox_with_unix_datagram.connect_unspec
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.tcp_fastopen ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.tcp_fastopen
# ok 157 protocol.tcp_sandbox_with_unix_datagram.tcp_fastopen
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.sendmsg_stream ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.sendmsg_stream
# ok 158 protocol.tcp_sandbox_with_unix_datagram.sendmsg_stream
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.sendmsg_dgram ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.sendmsg_dgram
# ok 159 protocol.tcp_sandbox_with_unix_datagram.sendmsg_dgram
# #  RUN           protocol.tcp_sandbox_with_unix_datagram.sendmsg_unspec ...
# #            OK  protocol.tcp_sandbox_with_unix_datagram.sendmsg_unspec
# ok 160 protocol.tcp_sandbox_with_unix_datagram.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.bind ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.bind
# ok 161 protocol.udp_sandbox_with_ipv4_udp1.bind
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.connect ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.connect
# ok 162 protocol.udp_sandbox_with_ipv4_udp1.connect
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.bind_unspec
# ok 163 protocol.udp_sandbox_with_ipv4_udp1.bind_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.connect_unspec
# ok 164 protocol.udp_sandbox_with_ipv4_udp1.connect_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.tcp_fastopen
# ok 165 protocol.udp_sandbox_with_ipv4_udp1.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.sendmsg_stream
# ok 166 protocol.udp_sandbox_with_ipv4_udp1.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.sendmsg_dgram ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.sendmsg_dgram
# ok 167 protocol.udp_sandbox_with_ipv4_udp1.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_ipv4_udp1.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp1.sendmsg_unspec
# ok 168 protocol.udp_sandbox_with_ipv4_udp1.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.bind ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.bind
# ok 169 protocol.udp_sandbox_with_ipv4_udp2.bind
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.connect ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.connect
# ok 170 protocol.udp_sandbox_with_ipv4_udp2.connect
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.bind_unspec
# ok 171 protocol.udp_sandbox_with_ipv4_udp2.bind_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.connect_unspec
# ok 172 protocol.udp_sandbox_with_ipv4_udp2.connect_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.tcp_fastopen
# ok 173 protocol.udp_sandbox_with_ipv4_udp2.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.sendmsg_stream
# ok 174 protocol.udp_sandbox_with_ipv4_udp2.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.sendmsg_dgram ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.sendmsg_dgram
# ok 175 protocol.udp_sandbox_with_ipv4_udp2.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_ipv4_udp2.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_udp2.sendmsg_unspec
# ok 176 protocol.udp_sandbox_with_ipv4_udp2.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.bind ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.bind
# ok 177 protocol.udp_sandbox_with_ipv6_udp1.bind
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.connect ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.connect
# ok 178 protocol.udp_sandbox_with_ipv6_udp1.connect
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.bind_unspec
# ok 179 protocol.udp_sandbox_with_ipv6_udp1.bind_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.connect_unspec
# ok 180 protocol.udp_sandbox_with_ipv6_udp1.connect_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.tcp_fastopen
# ok 181 protocol.udp_sandbox_with_ipv6_udp1.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.sendmsg_stream
# ok 182 protocol.udp_sandbox_with_ipv6_udp1.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.sendmsg_dgram ...
# # net_test.c:395:sendmsg_dgram:Expected -EACCES (-13) == ret (-11)
# # net_test.c:1614:sendmsg_dgram:Expected 0 (0) == test_sendmsg(_metadata, &variant->prot, client_fd, srv0_fd, &self->srv0, restricted, false) (-1)
# # net_test.c:1646:sendmsg_dgram:Expected EXIT_SUCCESS (0) == WEXITSTATUS(status) (1)
# # net_test.c:1681:sendmsg_dgram:Expected EXIT_SUCCESS (0) == WEXITSTATUS(status) (1)
# # sendmsg_dgram: Test failed
# #          FAIL  protocol.udp_sandbox_with_ipv6_udp1.sendmsg_dgram
# not ok 183 protocol.udp_sandbox_with_ipv6_udp1.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_ipv6_udp1.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp1.sendmsg_unspec
# ok 184 protocol.udp_sandbox_with_ipv6_udp1.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.bind ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.bind
# ok 185 protocol.udp_sandbox_with_ipv6_udp2.bind
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.connect ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.connect
# ok 186 protocol.udp_sandbox_with_ipv6_udp2.connect
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.bind_unspec
# ok 187 protocol.udp_sandbox_with_ipv6_udp2.bind_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.connect_unspec
# ok 188 protocol.udp_sandbox_with_ipv6_udp2.connect_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.tcp_fastopen
# ok 189 protocol.udp_sandbox_with_ipv6_udp2.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.sendmsg_stream
# ok 190 protocol.udp_sandbox_with_ipv6_udp2.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.sendmsg_dgram ...
# # net_test.c:395:sendmsg_dgram:Expected -EACCES (-13) == ret (-11)
# # net_test.c:1614:sendmsg_dgram:Expected 0 (0) == test_sendmsg(_metadata, &variant->prot, client_fd, srv0_fd, &self->srv0, restricted, false) (-1)
# # net_test.c:1646:sendmsg_dgram:Expected EXIT_SUCCESS (0) == WEXITSTATUS(status) (1)
# # net_test.c:1681:sendmsg_dgram:Expected EXIT_SUCCESS (0) == WEXITSTATUS(status) (1)
# # sendmsg_dgram: Test failed
# #          FAIL  protocol.udp_sandbox_with_ipv6_udp2.sendmsg_dgram
# not ok 191 protocol.udp_sandbox_with_ipv6_udp2.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_ipv6_udp2.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_udp2.sendmsg_unspec
# ok 192 protocol.udp_sandbox_with_ipv6_udp2.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.bind ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.bind
# ok 193 protocol.udp_sandbox_with_ipv4_tcp.bind
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.connect ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.connect
# ok 194 protocol.udp_sandbox_with_ipv4_tcp.connect
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.bind_unspec
# ok 195 protocol.udp_sandbox_with_ipv4_tcp.bind_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.connect_unspec
# ok 196 protocol.udp_sandbox_with_ipv4_tcp.connect_unspec
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.tcp_fastopen
# ok 197 protocol.udp_sandbox_with_ipv4_tcp.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.sendmsg_stream
# ok 198 protocol.udp_sandbox_with_ipv4_tcp.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.sendmsg_dgram ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.sendmsg_dgram
# ok 199 protocol.udp_sandbox_with_ipv4_tcp.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_ipv4_tcp.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv4_tcp.sendmsg_unspec
# ok 200 protocol.udp_sandbox_with_ipv4_tcp.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.bind ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.bind
# ok 201 protocol.udp_sandbox_with_ipv6_tcp.bind
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.connect ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.connect
# ok 202 protocol.udp_sandbox_with_ipv6_tcp.connect
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.bind_unspec
# ok 203 protocol.udp_sandbox_with_ipv6_tcp.bind_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.connect_unspec
# ok 204 protocol.udp_sandbox_with_ipv6_tcp.connect_unspec
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.tcp_fastopen
# ok 205 protocol.udp_sandbox_with_ipv6_tcp.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.sendmsg_stream
# ok 206 protocol.udp_sandbox_with_ipv6_tcp.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.sendmsg_dgram ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.sendmsg_dgram
# ok 207 protocol.udp_sandbox_with_ipv6_tcp.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_ipv6_tcp.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_ipv6_tcp.sendmsg_unspec
# ok 208 protocol.udp_sandbox_with_ipv6_tcp.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_unix_stream.bind ...
# #            OK  protocol.udp_sandbox_with_unix_stream.bind
# ok 209 protocol.udp_sandbox_with_unix_stream.bind
# #  RUN           protocol.udp_sandbox_with_unix_stream.connect ...
# #            OK  protocol.udp_sandbox_with_unix_stream.connect
# ok 210 protocol.udp_sandbox_with_unix_stream.connect
# #  RUN           protocol.udp_sandbox_with_unix_stream.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_unix_stream.bind_unspec
# ok 211 protocol.udp_sandbox_with_unix_stream.bind_unspec
# #  RUN           protocol.udp_sandbox_with_unix_stream.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_unix_stream.connect_unspec
# ok 212 protocol.udp_sandbox_with_unix_stream.connect_unspec
# #  RUN           protocol.udp_sandbox_with_unix_stream.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_unix_stream.tcp_fastopen
# ok 213 protocol.udp_sandbox_with_unix_stream.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_unix_stream.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_unix_stream.sendmsg_stream
# ok 214 protocol.udp_sandbox_with_unix_stream.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_unix_stream.sendmsg_dgram ...
# #            OK  protocol.udp_sandbox_with_unix_stream.sendmsg_dgram
# ok 215 protocol.udp_sandbox_with_unix_stream.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_unix_stream.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_unix_stream.sendmsg_unspec
# ok 216 protocol.udp_sandbox_with_unix_stream.sendmsg_unspec
# #  RUN           protocol.udp_sandbox_with_unix_datagram.bind ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.bind
# ok 217 protocol.udp_sandbox_with_unix_datagram.bind
# #  RUN           protocol.udp_sandbox_with_unix_datagram.connect ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.connect
# ok 218 protocol.udp_sandbox_with_unix_datagram.connect
# #  RUN           protocol.udp_sandbox_with_unix_datagram.bind_unspec ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.bind_unspec
# ok 219 protocol.udp_sandbox_with_unix_datagram.bind_unspec
# #  RUN           protocol.udp_sandbox_with_unix_datagram.connect_unspec ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.connect_unspec
# ok 220 protocol.udp_sandbox_with_unix_datagram.connect_unspec
# #  RUN           protocol.udp_sandbox_with_unix_datagram.tcp_fastopen ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.tcp_fastopen
# ok 221 protocol.udp_sandbox_with_unix_datagram.tcp_fastopen
# #  RUN           protocol.udp_sandbox_with_unix_datagram.sendmsg_stream ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.sendmsg_stream
# ok 222 protocol.udp_sandbox_with_unix_datagram.sendmsg_stream
# #  RUN           protocol.udp_sandbox_with_unix_datagram.sendmsg_dgram ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.sendmsg_dgram
# ok 223 protocol.udp_sandbox_with_unix_datagram.sendmsg_dgram
# #  RUN           protocol.udp_sandbox_with_unix_datagram.sendmsg_unspec ...
# #            OK  protocol.udp_sandbox_with_unix_datagram.sendmsg_unspec
# ok 224 protocol.udp_sandbox_with_unix_datagram.sendmsg_unspec
# #  RUN           ipv4.no_sandbox_with_tcp.from_unix_to_inet ...
# #            OK  ipv4.no_sandbox_with_tcp.from_unix_to_inet
# ok 225 ipv4.no_sandbox_with_tcp.from_unix_to_inet
# #  RUN           ipv4.tcp_sandbox_with_tcp.from_unix_to_inet ...
# #            OK  ipv4.tcp_sandbox_with_tcp.from_unix_to_inet
# ok 226 ipv4.tcp_sandbox_with_tcp.from_unix_to_inet
# #  RUN           ipv4.udp_sandbox_with_tcp.from_unix_to_inet ...
# #            OK  ipv4.udp_sandbox_with_tcp.from_unix_to_inet
# ok 227 ipv4.udp_sandbox_with_tcp.from_unix_to_inet
# #  RUN           ipv4.no_sandbox_with_udp.from_unix_to_inet ...
# #            OK  ipv4.no_sandbox_with_udp.from_unix_to_inet
# ok 228 ipv4.no_sandbox_with_udp.from_unix_to_inet
# #  RUN           ipv4.tcp_sandbox_with_udp.from_unix_to_inet ...
# #            OK  ipv4.tcp_sandbox_with_udp.from_unix_to_inet
# ok 229 ipv4.tcp_sandbox_with_udp.from_unix_to_inet
# #  RUN           ipv4.udp_sandbox_with_udp.from_unix_to_inet ...
# #            OK  ipv4.udp_sandbox_with_udp.from_unix_to_inet
# ok 230 ipv4.udp_sandbox_with_udp.from_unix_to_inet
# #  RUN           tcp_layers.no_sandbox_with_ipv4.ruleset_overlap ...
# #            OK  tcp_layers.no_sandbox_with_ipv4.ruleset_overlap
# ok 231 tcp_layers.no_sandbox_with_ipv4.ruleset_overlap
# #  RUN           tcp_layers.no_sandbox_with_ipv4.ruleset_expand ...
# #            OK  tcp_layers.no_sandbox_with_ipv4.ruleset_expand
# ok 232 tcp_layers.no_sandbox_with_ipv4.ruleset_expand
# #  RUN           tcp_layers.one_sandbox_with_ipv4.ruleset_overlap ...
# #            OK  tcp_layers.one_sandbox_with_ipv4.ruleset_overlap
# ok 233 tcp_layers.one_sandbox_with_ipv4.ruleset_overlap
# #  RUN           tcp_layers.one_sandbox_with_ipv4.ruleset_expand ...
# #            OK  tcp_layers.one_sandbox_with_ipv4.ruleset_expand
# ok 234 tcp_layers.one_sandbox_with_ipv4.ruleset_expand
# #  RUN           tcp_layers.two_sandboxes_with_ipv4.ruleset_overlap ...
# #            OK  tcp_layers.two_sandboxes_with_ipv4.ruleset_overlap
# ok 235 tcp_layers.two_sandboxes_with_ipv4.ruleset_overlap
# #  RUN           tcp_layers.two_sandboxes_with_ipv4.ruleset_expand ...
# #            OK  tcp_layers.two_sandboxes_with_ipv4.ruleset_expand
# ok 236 tcp_layers.two_sandboxes_with_ipv4.ruleset_expand
# #  RUN           tcp_layers.three_sandboxes_with_ipv4.ruleset_overlap ...
# #            OK  tcp_layers.three_sandboxes_with_ipv4.ruleset_overlap
# ok 237 tcp_layers.three_sandboxes_with_ipv4.ruleset_overlap
# #  RUN           tcp_layers.three_sandboxes_with_ipv4.ruleset_expand ...
# #            OK  tcp_layers.three_sandboxes_with_ipv4.ruleset_expand
# ok 238 tcp_layers.three_sandboxes_with_ipv4.ruleset_expand
# #  RUN           tcp_layers.no_sandbox_with_ipv6.ruleset_overlap ...
# #            OK  tcp_layers.no_sandbox_with_ipv6.ruleset_overlap
# ok 239 tcp_layers.no_sandbox_with_ipv6.ruleset_overlap
# #  RUN           tcp_layers.no_sandbox_with_ipv6.ruleset_expand ...
# #            OK  tcp_layers.no_sandbox_with_ipv6.ruleset_expand
# ok 240 tcp_layers.no_sandbox_with_ipv6.ruleset_expand
# #  RUN           tcp_layers.one_sandbox_with_ipv6.ruleset_overlap ...
# #            OK  tcp_layers.one_sandbox_with_ipv6.ruleset_overlap
# ok 241 tcp_layers.one_sandbox_with_ipv6.ruleset_overlap
# #  RUN           tcp_layers.one_sandbox_with_ipv6.ruleset_expand ...
# #            OK  tcp_layers.one_sandbox_with_ipv6.ruleset_expand
# ok 242 tcp_layers.one_sandbox_with_ipv6.ruleset_expand
# #  RUN           tcp_layers.two_sandboxes_with_ipv6.ruleset_overlap ...
# #            OK  tcp_layers.two_sandboxes_with_ipv6.ruleset_overlap
# ok 243 tcp_layers.two_sandboxes_with_ipv6.ruleset_overlap
# #  RUN           tcp_layers.two_sandboxes_with_ipv6.ruleset_expand ...
# #            OK  tcp_layers.two_sandboxes_with_ipv6.ruleset_expand
# ok 244 tcp_layers.two_sandboxes_with_ipv6.ruleset_expand
# #  RUN           tcp_layers.three_sandboxes_with_ipv6.ruleset_overlap ...
# #            OK  tcp_layers.three_sandboxes_with_ipv6.ruleset_overlap
# ok 245 tcp_layers.three_sandboxes_with_ipv6.ruleset_overlap
# #  RUN           tcp_layers.three_sandboxes_with_ipv6.ruleset_expand ...
# #            OK  tcp_layers.three_sandboxes_with_ipv6.ruleset_expand
# ok 246 tcp_layers.three_sandboxes_with_ipv6.ruleset_expand
# #  RUN           mini.network_access_rights ...
# #            OK  mini.network_access_rights
# ok 247 mini.network_access_rights
# #  RUN           mini.ruleset_with_unknown_access ...
# #            OK  mini.ruleset_with_unknown_access
# ok 248 mini.ruleset_with_unknown_access
# #  RUN           mini.rule_with_unknown_access ...
# #            OK  mini.rule_with_unknown_access
# ok 249 mini.rule_with_unknown_access
# #  RUN           mini.rule_with_unhandled_access ...
# #            OK  mini.rule_with_unhandled_access
# ok 250 mini.rule_with_unhandled_access
# #  RUN           mini.inval ...
# #            OK  mini.inval
# ok 251 mini.inval
# #  RUN           mini.tcp_port_overflow ...
# #            OK  mini.tcp_port_overflow
# ok 252 mini.tcp_port_overflow
# #  RUN           ipv4_tcp.port_endianness ...
# #            OK  ipv4_tcp.port_endianness
# ok 253 ipv4_tcp.port_endianness
# #  RUN           ipv4_tcp.with_fs ...
# #            OK  ipv4_tcp.with_fs
# ok 254 ipv4_tcp.with_fs
# #  RUN           port_specific.no_sandbox_with_ipv4.bind_connect_zero ...
# #            OK  port_specific.no_sandbox_with_ipv4.bind_connect_zero
# ok 255 port_specific.no_sandbox_with_ipv4.bind_connect_zero
# #  RUN           port_specific.no_sandbox_with_ipv4.bind_connect_1023 ...
# #            OK  port_specific.no_sandbox_with_ipv4.bind_connect_1023
# ok 256 port_specific.no_sandbox_with_ipv4.bind_connect_1023
# #  RUN           port_specific.tcp_sandbox_with_ipv4.bind_connect_zero ...
# #            OK  port_specific.tcp_sandbox_with_ipv4.bind_connect_zero
# ok 257 port_specific.tcp_sandbox_with_ipv4.bind_connect_zero
# #  RUN           port_specific.tcp_sandbox_with_ipv4.bind_connect_1023 ...
# #            OK  port_specific.tcp_sandbox_with_ipv4.bind_connect_1023
# ok 258 port_specific.tcp_sandbox_with_ipv4.bind_connect_1023
# #  RUN           port_specific.udp_sandbox_with_ipv4.bind_connect_zero ...
# #            OK  port_specific.udp_sandbox_with_ipv4.bind_connect_zero
# ok 259 port_specific.udp_sandbox_with_ipv4.bind_connect_zero
# #  RUN           port_specific.udp_sandbox_with_ipv4.bind_connect_1023 ...
# #            OK  port_specific.udp_sandbox_with_ipv4.bind_connect_1023
# ok 260 port_specific.udp_sandbox_with_ipv4.bind_connect_1023
# #  RUN           port_specific.no_sandbox_with_ipv6.bind_connect_zero ...
# #            OK  port_specific.no_sandbox_with_ipv6.bind_connect_zero
# ok 261 port_specific.no_sandbox_with_ipv6.bind_connect_zero
# #  RUN           port_specific.no_sandbox_with_ipv6.bind_connect_1023 ...
# #            OK  port_specific.no_sandbox_with_ipv6.bind_connect_1023
# ok 262 port_specific.no_sandbox_with_ipv6.bind_connect_1023
# #  RUN           port_specific.tcp_sandbox_with_ipv6.bind_connect_zero ...
# #            OK  port_specific.tcp_sandbox_with_ipv6.bind_connect_zero
# ok 263 port_specific.tcp_sandbox_with_ipv6.bind_connect_zero
# #  RUN           port_specific.tcp_sandbox_with_ipv6.bind_connect_1023 ...
# #            OK  port_specific.tcp_sandbox_with_ipv6.bind_connect_1023
# ok 264 port_specific.tcp_sandbox_with_ipv6.bind_connect_1023
# #  RUN           port_specific.udp_sandbox_with_ipv6.bind_connect_zero ...
# #            OK  port_specific.udp_sandbox_with_ipv6.bind_connect_zero
# ok 265 port_specific.udp_sandbox_with_ipv6.bind_connect_zero
# #  RUN           port_specific.udp_sandbox_with_ipv6.bind_connect_1023 ...
# #            OK  port_specific.udp_sandbox_with_ipv6.bind_connect_1023
# ok 266 port_specific.udp_sandbox_with_ipv6.bind_connect_1023
# #  RUN           audit.ipv4_tcp.bind ...
# #            OK  audit.ipv4_tcp.bind
# ok 267 audit.ipv4_tcp.bind
# #  RUN           audit.ipv4_tcp.connect ...
# #            OK  audit.ipv4_tcp.connect
# ok 268 audit.ipv4_tcp.connect
# #  RUN           audit.ipv4_tcp.connect_quiet_bind ...
# #            OK  audit.ipv4_tcp.connect_quiet_bind
# ok 269 audit.ipv4_tcp.connect_quiet_bind
# #  RUN           audit.ipv4_tcp.connect_bound ...
# #            OK  audit.ipv4_tcp.connect_bound
# ok 270 audit.ipv4_tcp.connect_bound
# #  RUN           audit.ipv4_tcp.sendmsg ...
# #            OK  audit.ipv4_tcp.sendmsg
# ok 271 audit.ipv4_tcp.sendmsg
# #  RUN           audit.ipv4_udp.bind ...
# #            OK  audit.ipv4_udp.bind
# ok 272 audit.ipv4_udp.bind
# #  RUN           audit.ipv4_udp.connect ...
# #            OK  audit.ipv4_udp.connect
# ok 273 audit.ipv4_udp.connect
# #  RUN           audit.ipv4_udp.connect_quiet_bind ...
# #            OK  audit.ipv4_udp.connect_quiet_bind
# ok 274 audit.ipv4_udp.connect_quiet_bind
# #  RUN           audit.ipv4_udp.connect_bound ...
# #            OK  audit.ipv4_udp.connect_bound
# ok 275 audit.ipv4_udp.connect_bound
# #  RUN           audit.ipv4_udp.sendmsg ...
# #            OK  audit.ipv4_udp.sendmsg
# ok 276 audit.ipv4_udp.sendmsg
# #  RUN           audit.ipv6_tcp.bind ...
# #            OK  audit.ipv6_tcp.bind
# ok 277 audit.ipv6_tcp.bind
# #  RUN           audit.ipv6_tcp.connect ...
# #            OK  audit.ipv6_tcp.connect
# ok 278 audit.ipv6_tcp.connect
# #  RUN           audit.ipv6_tcp.connect_quiet_bind ...
# #            OK  audit.ipv6_tcp.connect_quiet_bind
# ok 279 audit.ipv6_tcp.connect_quiet_bind
# #  RUN           audit.ipv6_tcp.connect_bound ...
# #            OK  audit.ipv6_tcp.connect_bound
# ok 280 audit.ipv6_tcp.connect_bound
# #  RUN           audit.ipv6_tcp.sendmsg ...
# #            OK  audit.ipv6_tcp.sendmsg
# ok 281 audit.ipv6_tcp.sendmsg
# #  RUN           audit.ipv6_udp.bind ...
# #            OK  audit.ipv6_udp.bind
# ok 282 audit.ipv6_udp.bind
# #  RUN           audit.ipv6_udp.connect ...
# #            OK  audit.ipv6_udp.connect
# ok 283 audit.ipv6_udp.connect
# #  RUN           audit.ipv6_udp.connect_quiet_bind ...
# #            OK  audit.ipv6_udp.connect_quiet_bind
# ok 284 audit.ipv6_udp.connect_quiet_bind
# #  RUN           audit.ipv6_udp.connect_bound ...
# #            OK  audit.ipv6_udp.connect_bound
# ok 285 audit.ipv6_udp.connect_bound
# #  RUN           audit.ipv6_udp.sendmsg ...
# # net_test.c:3274:sendmsg:Expected -EACCES (-13) == sendto_variant(sock_fd, &self->srv1, "A", 1, 0) (-11)
# # sendmsg: Test failed
# #          FAIL  audit.ipv6_udp.sendmsg
# not ok 286 audit.ipv6_udp.sendmsg
# #  RUN           trace_net.unsandboxed.deny_access_net_bind ...
# #            OK  trace_net.unsandboxed.deny_access_net_bind
# ok 287 trace_net.unsandboxed.deny_access_net_bind
# #  RUN           trace_net.bind_denied.deny_access_net_bind ...
# #            OK  trace_net.bind_denied.deny_access_net_bind
# ok 288 trace_net.bind_denied.deny_access_net_bind
# #  RUN           trace_net.bind_allowed.deny_access_net_bind ...
# #            OK  trace_net.bind_allowed.deny_access_net_bind
# ok 289 trace_net.bind_allowed.deny_access_net_bind
# #  RUN           trace_net_address.ipv4_tcp_bind.deny_access_net ...
# #            OK  trace_net_address.ipv4_tcp_bind.deny_access_net
# ok 290 trace_net_address.ipv4_tcp_bind.deny_access_net
# #  RUN           trace_net_address.ipv4_udp_bind_zero.deny_access_net ...
# #            OK  trace_net_address.ipv4_udp_bind_zero.deny_access_net
# ok 291 trace_net_address.ipv4_udp_bind_zero.deny_access_net
# #  RUN           trace_net_address.ipv6_udp_autobind.deny_access_net ...
# # net_test.c:3723:deny_access_net:Expected 0 (0) == WEXITSTATUS(status) (4)
# # deny_access_net: Test terminated by assertion
# #          FAIL  trace_net_address.ipv6_udp_autobind.deny_access_net
# not ok 292 trace_net_address.ipv6_udp_autobind.deny_access_net
# #  RUN           trace_net_address.ipv6_unspec_udp_send_min.deny_access_net ...
# #            OK  trace_net_address.ipv6_unspec_udp_send_min.deny_access_net
# ok 293 trace_net_address.ipv6_unspec_udp_send_min.deny_access_net
# #  RUN           trace_net_check_rule.check_rule_net_fields ...
# #            OK  trace_net_check_rule.check_rule_net_fields
# ok 294 trace_net_check_rule.check_rule_net_fields
# # FAILED: 290 / 294 tests passed.
# # Totals: pass:290 fail:4 xfail:0 xpass:0 skip:0 error:0
not ok 5 selftests: landlock: net_test # exit=1


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261224/20261224091950.ba2f46a4-lkp@intel.com


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

