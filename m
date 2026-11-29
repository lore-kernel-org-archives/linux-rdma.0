Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968533;
	b=OngNJxxakneWwdxJ1JqQrKz+6nfU7LNROjefsWup/fR2BehGc7MBlmob+TJ+3oczYZpF
	 BVP3zjiTMiyupEEWhWMFEbGrJiUbHtFSkAQMOYUaJ4ygE3G2n91wL6s0ySw7xMkSLDRDn
	 DVRqO0vsOSWb82wrHefkHrDq8KwU+ICUkV6o1f4vgtaH04FsMgy1aUJD0bncRJ2hpooRA
	 daWQRQM4zvHy2Pp8glhAPTYeNRGR7GjnewWQC9NMdq0JuYjI56TCprLaZqMHdndIynvkN
	 xn2zDHn4bkOW/ETxwvnO4W4B/uCOp59d+Tz/RMF3GokqvQtCQU4ZcHZ0M4Ias8KwzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968533;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Al1cSEnp0UNnV4Uf9ytEE9Yz9F7H5QC1Gg/4U2lcXWQ=;
	b=agWf/5FlS1IXFQd358p3qzYHj1DL2zuZo9b42vRbc/u069rYMfBUjPhzRJqfWtPzlaeK
	 VGPyiDf78FPURK+Fryx5i23Zt2p87zgnbC+Ua62n8DIfHo0/Mqlxyt1M812rx7ZTPrhN2
	 Ewy/AuuMsQH0ubkrW9TSDF38Uc7AfY3PrmOoGgmAS4TmC24S6OQw15MH9Ys7zFbanKhBe
	 26jc0eWrX9gI5PahvS7SuZwy0K4oUPkJn04IaGVT2eFREaIKN6xulug6F4NJcDoIrYqH3
	 8u76bR99aAdn9uUXYXBisZBGxuBwQ/TDP4m+8mV7+a9FIGk0FFfrRZHf/fXYKGUDOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iv7LmhQb;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3005E606A323;
	Sun, 29 Nov 2026 16:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3005E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iv7LmhQb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795968532; x=1827504532;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mKL7Dim8hXlKD81egwg7peSIhRl2oQ/rMA3wIDCvCnU=;
  b=Iv7LmhQbOkesxftGFeT8WKc13WbiucNIBetw+Ry7T9HIgQMgXXHUERC2
   dv4/UoW7ApaUjrj5exEM1bt5+WOS3gWAG1npYWvkZJsR4lRvEylR5PFdq
   Nul4gt4r/rBpEfDuFW5dzbqsLdaD2vSY7b9F6tV87iwfqSlJqCoj9hi/2
   URi6hXaZzdmLHsBxTPpDbbo7Qul7CclvPyayYFRGMKVXJ4DKed95W0FaX
   45Yga8pYB9b1vpP5k3THBXURp6qQCSac6tn9hg/AJPLZ2CU3F4JnwKc1x
   3S0DAuKzm1l/hU9Qlj0Ghi3JerAfLuWb+7g/bSeQ84R/n1XpyGLTtqzy8
   Q==;
X-CSE-ConnectionGUID: nyys6QdFTd66dZ+b7vl67g==
X-CSE-MsgGUID: Qr5XDL/TQG+y1oN3NkBcfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4709625"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4709625"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:08:51 -0800
X-CSE-ConnectionGUID: yEuoheQERE2kBnwawa6yRg==
X-CSE-MsgGUID: bh1Rh2qBQ+uDP0aSCzkbwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12655678"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 29 Nov 2026 08:08:48 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXhSH-00000001ZAV-1IJy;
	Sun, 29 Nov 2026 16:08:45 +0000
Date: Mon, 30 Nov 2026 00:08:41 +0800
From: kernel test robot <lkp@intel.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, achender@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, jgg@ziepe.ca,
	leon@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com, linux-kernel@vger.kernel.org,
	hdanton@sina.com,
	syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v4] net/rds: defer CM id destruction to a workqueue
Message-ID: <20261130000118.mvVQ8b5B-lkp@intel.com>
References: <20261129094231.1368-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129094231.1368-1-chenaibing@cmss.chinamobile.com>

Hi Aibing,

kernel test robot noticed the following build errors:

[auto build test ERROR on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Aibing-Chen/net-rds-defer-CM-id-destruction-to-a-workqueue/20261129-174231
base:   net/main
patch link:    https://lore.kernel.org/r/20261129094231.1368-1-chenaibing%40cmss.chinamobile.com
patch subject: [PATCH net v4] net/rds: defer CM id destruction to a workqueue
config: s390-defconfig (https://download.01.org/0day-ci/archive/20261130/20261130000118.mvVQ8b5B-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130000118.mvVQ8b5B-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130000118.mvVQ8b5B-lkp@intel.com/

All errors (new ones prefixed by >>):

>> net/rds/ib.c:408:14: error: use of undeclared identifier 'rds_ib_probe_pending'; did you mean 'rds_destroy_pending'?
     408 |         atomic_dec(&rds_ib_probe_pending);
         |                     ^~~~~~~~~~~~~~~~~~~~
         |                     rds_destroy_pending
   net/rds/rds.h:997:20: note: 'rds_destroy_pending' declared here
     997 | static inline bool rds_destroy_pending(struct rds_connection *conn)
         |                    ^
   1 error generated.


vim +408 net/rds/ib.c

   398	
   399	static void rds_ib_destroy_id_work(struct work_struct *work)
   400	{
   401		struct rds_ib_destroy_work *w =
   402			container_of(work, struct rds_ib_destroy_work, work);
   403	
   404		rdma_destroy_id(w->cm_id);
   405		kfree(w);
   406	
   407		/* Matched by the decrement in this function. */
 > 408		atomic_dec(&rds_ib_probe_pending);
   409	}
   410	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
