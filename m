Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983995;
	b=vF/2yry5d5MoHTHOfJQRKbKRAm+UnxEVoQgqg7OJlzjorcdhPStbFl2fJqtLUO2M5GWa
	 3gkW5LrhUzqRq0VEfgHKbGtFKZ+8STaiTt+4XBKsa3J9RKxMqSNrz5uqnemHfJyIMWjO9
	 zVRFnxX9y1NmQrLrzmqPulSqeQ4LqDp9ixObDP6VqDPEL8t+MGAUJIREEj/Rl6h8uD6e3
	 958Rgx7r+U4ITufZp4Q/2csOnoLB3n2hKxlRflNW2lxG6yEKm1+wrfnDMvt+F5UmGxkwK
	 dKoO2G7kcXr830C5Ol25+NLN0bEkdYBOeyZGCISdQs0lXSoT7wCdYDLd3Wm0DZa5XfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983995;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OWMEfVeYt9ImaJ+3TZkGFqZyFpJXGuKxYks0PoVAKW8=;
	b=3gX6fPsP5m7ViE9wF9aRvK0BJezofaSNQ6zqu5vL8P6iWZjM3aD3mBPri+h0jnzFN5l1
	 rx0UhmwvqP6QDFEXm8OcwlWvfCLj2Hn1o/cCFaThluZzlvGeo/hIiwvLAlNKeKFmi7kr7
	 7sL/XRovuTIol/BgySHSVF9H3dHGfflbwV72rdkCxa94+Elw1do/EWvlgx2tnFvDl2N5f
	 vynPLwSgC5TavyCq3U0aEl99S1SMyxsxg9yLLR2m+kI0mRgVtGEnwPM4lZB4MY3toKfMM
	 C/LJOKInHarAnhESMRmQZcLqRMIrbZDtKBhD5/e9RDeJU8S/v1mRin1T+6EeT4Wo1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W5/E/2zj";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F3E606A327;
	Sun, 29 Nov 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F3E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W5/E/2zj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795983995; x=1827519995;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nufbEJUj2fxT/1KRKfUF9U8Hvo97ICYtpgqPV20IPlo=;
  b=W5/E/2zjVscs4oYrBcXRy+UQHFyTu7zyzPPhGgzOU4HztyAT11MBNHa8
   HPQMv42gQnlNl7repS+csRypopGyKQ26Lw3xVc3zXml35ARXYUkrhZUGV
   5UwDEoUNEokV1vTplK5b0+AsGN+RvKHdos+viQXJ+wS1FOb1cYXuDxB13
   U+zUT/XthdX6iicIbzLcB2AHgMrbz8yeB6d1/ER2a6OkxXOECeOXKiA21
   UN4uszWYKsvkSU6Ko2/ybxdEaRzw7nHG4icmsXmancTvEyQZdVJqwThFm
   g8vK19TIE5AhzZ7F4Az8QSN48deBNyYZlofcKATZFA33NwHLVLUzh+T1e
   A==;
X-CSE-ConnectionGUID: rMh3nMVEQmaZ3GWMfnF4Zg==
X-CSE-MsgGUID: uZlpvRm4TWCqrkQpUfhdWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4692986"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4692986"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 12:26:35 -0800
X-CSE-ConnectionGUID: jo8AmzIXTGu49jZGOtCJhw==
X-CSE-MsgGUID: Xqu1M0/USpuvA8+JvNO2NQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12944552"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 29 Nov 2026 12:26:31 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXlTg-00000001ZV3-0gZw;
	Sun, 29 Nov 2026 20:26:28 +0000
Date: Mon, 30 Nov 2026 04:25:29 +0800
From: kernel test robot <lkp@intel.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, achender@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, jgg@ziepe.ca, leon@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org, hdanton@sina.com,
	syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v4] net/rds: defer CM id destruction to a workqueue
Message-ID: <20261130042230.yz5LTggD-lkp@intel.com>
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
config: i386-randconfig-1004-20261129 (https://download.01.org/0day-ci/archive/20261130/20261130042230.yz5LTggD-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130042230.yz5LTggD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130042230.yz5LTggD-lkp@intel.com/

All errors (new ones prefixed by >>):

   net/rds/ib.c: In function 'rds_ib_destroy_id_work':
>> net/rds/ib.c:408:21: error: 'rds_ib_probe_pending' undeclared (first use in this function); did you mean 'rds_destroy_pending'?
     408 |         atomic_dec(&rds_ib_probe_pending);
         |                     ^~~~~~~~~~~~~~~~~~~~
         |                     rds_destroy_pending
   net/rds/ib.c:408:21: note: each undeclared identifier is reported only once for each function it appears in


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
