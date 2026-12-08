Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765200;
	b=Tc/zRCof1wEFygrJhiWgxyM4/sJrZwiPIPFm/AvjXOwaDL58KOhcCB36fHxgJf69pBIF
	 pl9y9yPuXT89lCEfywGz/41WqdiGSWroN0x+5YXpqjzIxTCSr99zFDnflThd4q022+zXu
	 E8zbxlKNtA+3go3bCdhrYj1WYEoy0LbQNEJekJOxJN1hMyekxYmjJJPbBAKzUkbdRDq6u
	 iUaslIXSR/QFUf6DI5lhc3k+a++n7NhcOG6iDJwUAIIC+tclaAtCi6u0eo6i644PkWSMu
	 fVe3sUo60b0pznYQYeQlRtIEAaIZT2TyVYdMlQIttbz/XyWh61/LRtBnq+jfoe4RgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765200;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HDnd0XFKPqJt8WVm/+GpOqzKrYnNm4n6u+3Wf1GxoDA=;
	b=TysfUUAXsKv24+91/95r/pTedP+LzCLOJ/vcdOImgQXkmki11IYU7ZV2YPdTNZixwk9K
	 NQPsmd8gdaDUWoVdaohDJoZacnoMRzazgcxNzHI5vNpWz5/RB4u8euj9tqV0/Yx+AjWwO
	 oAAWB/zscdtdl1+k9UbCqcbQbmJ0x7f+Cg/Hu7zVkU9DT6Ml5/nQzNiEU2GYonmsL6yS4
	 2oXLaXNmZnUe6We+MR+8iaAzngHyFKCfiqbtju7N8YrWzN8zLfAsnizR8Q/uY9aF39gdJ
	 jUpgHdz4JVr+mOXB/eOG8PFzDt2MArsPxgleNhhYz1v9TRnCtuib9R+2kugvoZQvuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="e6j/3Tby";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6E2606A334;
	Tue,  8 Dec 2026 21:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e6j/3Tby
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765200; x=1828301200;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pCxlytogc0TKDz8EaVmVOTmOYiQ5jVfkVDXjBsg/7zI=;
  b=e6j/3TbyecWS/4YGekJga23ZcPoCes5YcwC6qQe6HcjpS04gv+KXtPv7
   BFYnLrLRmnUgC9/xCugAulaOUFZsHXxKM1Dm4QTvl2uoMMnCieienUVli
   b+tHvroUAjHboCFVG255/aC2oE1OedN5QUpOpAzkAKDQt9DYc3laI7zEg
   t9RnnbsiYBASJ4M5hUKT6GxOAoqQnkRQVGhdysiKA5TZMyG5Eh7kNR1lJ
   FNUR/9KE5bfNUF3SCHvv/U376RyzCOfijDanc3e4CYAZN565LJDJG5FSN
   FS986LQYp2XpNhZO8Frf4U7SmorsS/TFZj5e7WvqteIfdQH23RAGr80AZ
   A==;
X-CSE-ConnectionGUID: fkHnBBkOTWahWx1DOZ4ynw==
X-CSE-MsgGUID: 0yjaBE62Q9iSNuwwhVHmKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="70056"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="70056"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:26:39 -0800
X-CSE-ConnectionGUID: nFyHrdQtQpqiHOimwSzWEA==
X-CSE-MsgGUID: uYgtVOM5QreqjZhsBSUwfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15227068"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 13:26:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb2hh-000000001Dj-09EX;
	Tue, 08 Dec 2026 21:26:29 +0000
Date: Wed, 9 Dec 2026 05:25:56 +0800
From: kernel test robot <lkp@intel.com>
To: Todd Freed <toddfreed@meta.com>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Andrew Lunn <andrew+netdev@lunn.ch>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Boris Pismenny <borisp@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
	Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Pedro Tammela <pctammela@mojatatu.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
	=?iso-8859-1?Q?Asbj=F8rn_Sloth_T=F8nnesen?= <ast@fiberby.net>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Toke =?iso-8859-1?Q?H=F8iland-J=F8rgensen?= <toke@redhat.com>
Subject: Re: [PATCH net-next v4 06/13] net/sched: add act_psp for psp
 transport mode
Message-ID: <20261209051914.2Wv6LeFY-lkp@intel.com>
References: <20261207224731.1740952-7-toddfreed@meta.com>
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
In-Reply-To: <20261207224731.1740952-7-toddfreed@meta.com>

Hi Todd,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d61ae230f2f0abf745283676f206950e8e545bf8]

url:    https://github.com/intel-lab-lkp/linux/commits/Todd-Freed/psp-get-netns-from-net_device-instead-of-sock/20261207-144714
base:   d61ae230f2f0abf745283676f206950e8e545bf8
patch link:    https://lore.kernel.org/r/20261207224731.1740952-7-toddfreed%40meta.com
patch subject: [PATCH net-next v4 06/13] net/sched: add act_psp for psp transport mode
config: i386-allyesconfig (https://download.01.org/0day-ci/archive/20261209/20261209051914.2Wv6LeFY-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209051914.2Wv6LeFY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209051914.2Wv6LeFY-lkp@intel.com/

All warnings (new ones prefixed by >>):

   net/sched/act_psp.c: In function 'tcf_psp_md_create':
   net/sched/act_psp.c:218:24: error: return from pointer to non-enclosed address space
     218 |                 return ERR_PTR(-ENOENT);
         |                        ^~~~~~~~~~~~~~~~
   net/sched/act_psp.c:218:24: note: expected 'struct metadata_dst * __seg_fs*' but pointer is of type 'void *'
   net/sched/act_psp.c:240:16: error: return from pointer to non-enclosed address space
     240 |         return ERR_PTR(-ENOMEM);
         |                ^~~~~~~~~~~~~~~~
   net/sched/act_psp.c:240:16: note: expected 'struct metadata_dst * __seg_fs*' but pointer is of type 'void *'
   net/sched/act_psp.c: In function 'tcf_psp_init':
   net/sched/act_psp.c:299:28: error: passing argument 1 of 'IS_ERR' from pointer to non-enclosed address space
     299 |                 if (IS_ERR(md)) {
         |                            ^~
   In file included from include/linux/cleanup.h:6,
                    from include/linux/jump_label.h:78,
                    from include/linux/dynamic_debug.h:6,
                    from include/linux/printk.h:620,
                    from include/asm-generic/bug.h:31,
                    from arch/x86/include/asm/bug.h:195,
                    from arch/x86/include/asm/alternative.h:9,
                    from arch/x86/include/asm/barrier.h:5,
                    from include/asm-generic/bitops/generic-non-atomic.h:7,
                    from include/linux/bitops.h:28,
                    from include/linux/kernel.h:23,
                    from include/linux/skbuff.h:13,
                    from include/linux/ip.h:16,
                    from net/sched/act_psp.c:14:
   include/linux/err.h:76:69: note: expected 'const void *' but argument is of type 'struct metadata_dst * __seg_fs*'
      76 | static __always_inline bool __must_check IS_ERR(__force const void *ptr)
         |                                                         ~~~~~~~~~~~~^~~
   net/sched/act_psp.c:300:39: error: passing argument 1 of 'PTR_ERR' from pointer to non-enclosed address space
     300 |                         ret = PTR_ERR(md);
         |                                       ^~
   include/linux/err.h:63:70: note: expected 'const void *' but argument is of type 'struct metadata_dst * __seg_fs*'
      63 | static __always_inline long __must_check PTR_ERR(__force const void *ptr)
         |                                                          ~~~~~~~~~~~~^~~
   net/sched/act_psp.c: In function 'tcf_psp_md_create':
>> net/sched/act_psp.c:241:1: warning: control reaches end of non-void function [-Wreturn-type]
     241 | }
         | ^


vim +241 net/sched/act_psp.c

   202	
   203	/* One dst per CPU: the CPUs encapsulating with the action don't share the
   204	 * dst's refcount
   205	 */
   206	static struct metadata_dst * __percpu *
   207	tcf_psp_md_create(struct net *net, struct nlattr *id_attr,
   208			  struct netlink_ext_ack *extack)
   209	{
   210		struct metadata_dst * __percpu *md;
   211		struct psp_assoc *pas;
   212		int cpu;
   213	
   214		pas = psp_assoc_get_by_id(net, nla_get_u32(id_attr));
   215		if (!pas) {
   216			NL_SET_ERR_MSG_ATTR(extack, id_attr,
   217					    "PSP association not found");
   218			return ERR_PTR(-ENOENT);
   219		}
   220	
   221		md = alloc_percpu(struct metadata_dst *);
   222		if (!md)
   223			goto err;
   224		for_each_possible_cpu(cpu) {
   225			struct metadata_dst *md_cpu = psp_md_alloc(pas);
   226	
   227			if (!md_cpu) {
   228				tcf_psp_md_free(md);
   229				goto err;
   230			}
   231			*per_cpu_ptr(md, cpu) = md_cpu;
   232		}
   233		/* the dsts hold their own references on the association */
   234		psp_assoc_put(pas);
   235	
   236		return md;
   237	
   238	err:
   239		psp_assoc_put(pas);
   240		return ERR_PTR(-ENOMEM);
 > 241	}
   242	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
