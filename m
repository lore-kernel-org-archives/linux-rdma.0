Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921698;
	b=zKWwVuV7A2nVpmymrqG8l73cnc3uUcSZ3Y2hSaeUPjleMUT51Y4P8t2uTUH+GlHu2+D0
	 E4IFTS88HiF3AlJccXtdw+I1hz5zWQYZ0KckFu9hP3hMp6FA4F6rsrZFdD4/5zgJ+T1T2
	 RGMaeXxCJKk5pagWu3yCUiqGLOSwfS/JhOKYbaljx62GA4kEyHiQnwGTYHeC/rnLJ8TW9
	 7D7QN4YsdpYHei/QUUMHuZ13txt7NjhPYY6Gs2mBukTrMnC62eZ2+Dd91En9qbD8lO5XA
	 kY+xBvCDitCCncdRmDjYdAbBcC6bSXNTxwq1YQPFwE9R/XMpeETnBKrXDqGjQE3GXWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921698;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BRD2zR1OHMV7VEsJKyGSKwL9Eu1H3o0j6LYDbSpaUtw=;
	b=o7/WS0S+VThjP3HSZSaPHITi1oJrsh1gjrEYbzwwKn9Hy9HAUkEM1/T3/U2czUlYKhx7
	 FAx/fkrA+io8fJiisZLMerJaYW2dTq1vCyB9H4ltDMPEeb4cyH+sLL0tnc1vxVOFLlZSx
	 mmJwvus0n/gnF2U4rc/t2/43n6kYfzhjNT1rTCBnKhs/wyBdHTUTpwWvJycCrkmTKNtqU
	 5bxXhH3rtWIIuLpvrXDWst8OBFKIgThRCi8nFKCJ3JZ3fTCMdxAqRuBISMhCM345Dg2kH
	 8pm9iPSFF1As3TMri8lgowxanuPh7Jk38sIji8rflfD0s28Yso046V0NogoBj9Gl24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VUWJR+nU;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282E9606A31D;
	Thu, 10 Dec 2026 16:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VUWJR+nU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796921698; x=1828457698;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BRD2zR1OHMV7VEsJKyGSKwL9Eu1H3o0j6LYDbSpaUtw=;
  b=VUWJR+nU6mmb/j27VLe56ZV//4nF5hqNKf2v1e6wbhqjYy57y8SK0rbZ
   1N3di5SsJ8qzJUxmRpdBGFVu9NuKlkEOSst+hJu7tM1DQu/6bhGGVL/6k
   ZYegc/xiToKxgFp3jol5rdRBuK4oQgzakGWnwYR1nYpBJmv+HVBjRGm60
   J0VEc76hqCzTnAKBwpfoo4JWYFZ2yNCHEnxCCIkrxrru3MvEAUZ/A10xc
   Sayw8ssKAwkpbj5TlVWFUNncC1+xoY5ujTQQ9J3JbjHxgp+DTvjf5QBX6
   L6Wr+JX+nDJXicWZhc1T8gN0j2fCyqiA5N8oGBU7qCIsvPMrcBbuvVgjD
   A==;
X-CSE-ConnectionGUID: 9/a9L9paQXi6lMd+v9HOyg==
X-CSE-MsgGUID: RvWHGEYFRRyG0d1JZMdikA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5940662"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5940662"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:54:57 -0800
X-CSE-ConnectionGUID: gnIy/5mfTf+90G7GeaMBHA==
X-CSE-MsgGUID: 7qayl9FbTFGEXaFDkMSNGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15646339"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 10 Dec 2026 08:54:51 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbhPs-000000006hH-0NxS;
	Thu, 10 Dec 2026 16:54:48 +0000
Date: Fri, 11 Dec 2026 00:53:52 +0800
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
Message-ID: <20261211003746.pSAFnSmZ-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on d61ae230f2f0abf745283676f206950e8e545bf8]

url:    https://github.com/intel-lab-lkp/linux/commits/Todd-Freed/psp-get-netns-from-net_device-instead-of-sock/20261207-144714
base:   d61ae230f2f0abf745283676f206950e8e545bf8
patch link:    https://lore.kernel.org/r/20261207224731.1740952-7-toddfreed%40meta.com
patch subject: [PATCH net-next v4 06/13] net/sched: add act_psp for psp transport mode
config: i386-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211003746.pSAFnSmZ-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211003746.pSAFnSmZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211003746.pSAFnSmZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   net/sched/act_psp.c: In function 'tcf_psp_md_create':
>> net/sched/act_psp.c:218:24: error: return from pointer to non-enclosed address space
     218 |                 return ERR_PTR(-ENOENT);
         |                        ^~~~~~~~~~~~~~~~
   net/sched/act_psp.c:218:24: note: expected 'struct metadata_dst * __seg_fs*' but pointer is of type 'void *'
   net/sched/act_psp.c:240:16: error: return from pointer to non-enclosed address space
     240 |         return ERR_PTR(-ENOMEM);
         |                ^~~~~~~~~~~~~~~~
   net/sched/act_psp.c:240:16: note: expected 'struct metadata_dst * __seg_fs*' but pointer is of type 'void *'
   net/sched/act_psp.c: In function 'tcf_psp_init':
>> net/sched/act_psp.c:299:28: error: passing argument 1 of 'IS_ERR' from pointer to non-enclosed address space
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
>> net/sched/act_psp.c:300:39: error: passing argument 1 of 'PTR_ERR' from pointer to non-enclosed address space
     300 |                         ret = PTR_ERR(md);
         |                                       ^~
   include/linux/err.h:63:70: note: expected 'const void *' but argument is of type 'struct metadata_dst * __seg_fs*'
      63 | static __always_inline long __must_check PTR_ERR(__force const void *ptr)
         |                                                          ~~~~~~~~~~~~^~~
   net/sched/act_psp.c: In function 'tcf_psp_md_create':
   net/sched/act_psp.c:241:1: warning: control reaches end of non-void function [-Wreturn-type]
     241 | }
         | ^


vim +218 net/sched/act_psp.c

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
 > 218			return ERR_PTR(-ENOENT);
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
   241	}
   242	
   243	static int tcf_psp_init(struct net *net, struct nlattr *nla,
   244				struct nlattr *est, struct tc_action **a,
   245				struct tcf_proto *tp, u32 flags,
   246				struct netlink_ext_ack *extack)
   247	{
   248		struct tc_action_net *tn = net_generic(net, act_psp_ops.net_id);
   249		bool bind = flags & TCA_ACT_FLAGS_BIND;
   250		struct nlattr *tb[TCA_PSP_MAX + 1];
   251		struct tcf_psp_params *params_new;
   252		struct metadata_dst * __percpu *md = NULL;
   253		struct tcf_chain *goto_ch = NULL;
   254		struct tc_psp *parm;
   255		bool exists = false;
   256		int ret = 0, err;
   257		struct tcf_psp *p;
   258		u32 psp_action;
   259		u32 index;
   260	
   261		if (!nla) {
   262			NL_SET_ERR_MSG(extack, "PSP action requires attributes");
   263			return -EINVAL;
   264		}
   265	
   266		err = nla_parse_nested(tb, TCA_PSP_MAX, nla, psp_policy, extack);
   267		if (err < 0)
   268			return err;
   269	
   270		if (!tb[TCA_PSP_PARMS]) {
   271			NL_SET_ERR_MSG(extack, "Missing PSP action parameters");
   272			return -EINVAL;
   273		}
   274	
   275		parm = nla_data(tb[TCA_PSP_PARMS]);
   276		index = parm->index;
   277		err = tcf_idr_check_alloc(tn, &index, a, bind);
   278		if (err < 0)
   279			return err;
   280		exists = err;
   281		if (exists && bind)
   282			return ACT_P_BOUND;
   283	
   284		if (NL_REQ_ATTR_CHECK(extack, nla, tb, TCA_PSP_ACTION)) {
   285			NL_SET_ERR_MSG(extack, "Missing PSP action, encap or decap");
   286			ret = -EINVAL;
   287			goto err_out;
   288		}
   289		psp_action = nla_get_u32(tb[TCA_PSP_ACTION]);
   290	
   291		switch (psp_action) {
   292		case TCA_PSP_ACT_ENCAP:
   293			if (NL_REQ_ATTR_CHECK(extack, nla, tb, TCA_PSP_ASSOC_ID)) {
   294				NL_SET_ERR_MSG(extack, "Missing PSP association ID");
   295				ret = -EINVAL;
   296				goto err_out;
   297			}
   298			md = tcf_psp_md_create(net, tb[TCA_PSP_ASSOC_ID], extack);
 > 299			if (IS_ERR(md)) {
 > 300				ret = PTR_ERR(md);
   301				md = NULL;
   302				goto err_out;
   303			}
   304			break;
   305		case TCA_PSP_ACT_DECAP:
   306			if (tb[TCA_PSP_ASSOC_ID]) {
   307				NL_SET_ERR_MSG_ATTR(extack, tb[TCA_PSP_ASSOC_ID],
   308						    "decap takes no PSP association");
   309				ret = -EINVAL;
   310				goto err_out;
   311			}
   312			break;
   313		}
   314	
   315		if (!exists) {
   316			ret = tcf_idr_create(tn, index, est, a, &act_psp_ops, bind,
   317					     flags);
   318			if (ret)
   319				goto release_md;
   320	
   321			ret = ACT_P_CREATED;
   322		} else if (!(flags & TCA_ACT_FLAGS_REPLACE)) {
   323			NL_SET_ERR_MSG(extack, "PSP action already exists");
   324			ret = -EEXIST;
   325			goto release_md;
   326		}
   327	
   328		err = tcf_action_check_ctrlact(parm->action, tp, &goto_ch, extack);
   329		if (err < 0) {
   330			ret = err;
   331			exists = true;
   332			goto release_md;
   333		}
   334		p = to_psp(*a);
   335	
   336		params_new = kzalloc_obj(*params_new);
   337		if (!params_new) {
   338			ret = -ENOMEM;
   339			exists = true;
   340			goto put_chain;
   341		}
   342		params_new->action = parm->action;
   343		params_new->psp_action = psp_action;
   344		params_new->md = md;
   345	
   346		spin_lock_bh(&p->tcf_lock);
   347		goto_ch = tcf_action_set_ctrlact(*a, parm->action, goto_ch);
   348		params_new = rcu_replace_pointer(p->params, params_new,
   349						 lockdep_is_held(&p->tcf_lock));
   350		spin_unlock_bh(&p->tcf_lock);
   351	
   352		tcf_psp_release_params(params_new);
   353		if (goto_ch)
   354			tcf_chain_put_by_act(goto_ch);
   355	
   356		return ret;
   357	
   358	put_chain:
   359		if (goto_ch)
   360			tcf_chain_put_by_act(goto_ch);
   361	release_md:
   362		tcf_psp_md_free(md);
   363	err_out:
   364		if (exists)
   365			tcf_idr_release(*a, bind);
   366		else
   367			tcf_idr_cleanup(tn, index);
   368		return ret;
   369	}
   370	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
