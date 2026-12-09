Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802218;
	b=1XYwsfeNDdcW/SocVYmqa4n3VPbCXfCck+ETT5+hCPgVpWAy68jZkE2P3wzsRcyqGZE5
	 YeTKktGFdQSYvWqaDTwqzPxLOPaO/UMhL18BZKYvKZWnvV2/PqAZ1aNPmU7wxDIgdSHLF
	 lfVijyVO32+qeN8C4GTUGpaH8qyBaBf95TqnYa44vXKXHgzvHtmqgvctkPZ+PGf+leTau
	 WQgiEPG5tqa3vvYXulXsk+UCeYw31Z4sz0XyyBK9iGKYqXRpR5+AgdMkIDZWZZ2zw4nmv
	 FYjl2VIQl38cOU/6bPYxb95HHRe4M+mICWtCVUGSnZdanRCTjqHI40qUkIiC2m3DaMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:User-Agent:X-Originating-IP:X-ClientProxiedBy;
	bh=RsSejlIGNFaJZ5CjkTzLQDwVD2MPsUmnVdO4W3CVRxw=;
	b=pZyn1eM0HTLzLZDr+dpvHQ13VQu3M3b7Div9BModJTVHJWd/3zQCe/VEKhx2V9Zbc4BB
	 70hb5+4p3g5dFzdmH2E3iuRO69tz4Q0N5rpQ/WZyxVLQoMRr3bo6vgIHjnCYopEbdqr0A
	 OSIGu+TdR7vhoWGdCX9fQybeaMKdNpUopzhXbe9St5sLx9RCLggs9+E9Ya+ssN7McPMb6
	 jVbU1yhkWjKqfgAnzLCo4rCGGZZ5GGitOVZUh0JKI8jjF1yu+yiXzHhKV1NghVcesNLiu
	 f7VOGEruupVTanJGkdsfDjECnbh5Bph/9ZmutgFq/V5sv7+2CXgUSzwRlgRRKS3eSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nQVvOnZW;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FEE606A330
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 07:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FEE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nQVvOnZW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796802218; x=1828338218;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=RsSejlIGNFaJZ5CjkTzLQDwVD2MPsUmnVdO4W3CVRxw=;
  b=nQVvOnZW0SSOudpm2GY+xaeEcNpWQBC5AjES4mrySfX/X72EQuFdG9ok
   DlemB1S9DdYkDzdVpLR5TBp3BMmMadvOGN2XNSQJJ9qGAt7i/F1IbE/82
   TBW21mf16Y+5P5k6PCf1t8Tfasx2SxTQpJZt75nIjuawTAnv/H30As+Ry
   j1dQN905gAvMS4ujik/t8geqZHAFTrouPOXgYKyJq8yo15NBO9aIlfTZL
   QXdPTAf0c9tHu8/3+KVPNUDsVgHMX03ON0nTTFIIXaWZBYFQNBGhmjZdv
   /tzyiqEvOKBVqkKJoqTlg2OvudhtQf9mwYGlLhMDf0Pjh5Np9KeTBA49V
   w==;
X-CSE-ConnectionGUID: Z8VtEHDzScWpssZv1kS+rw==
X-CSE-MsgGUID: m6/+LIcKSfqL/pUbapEAOg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36459260"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:43:34 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:4914]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 5a42672a-595d-45f1-bfa4-d274e5abbcb1; Wed, 9 Dec 2026 07:43:34 +0000 (UTC)
X-Farcaster-Flow-ID: 5a42672a-595d-45f1-bfa4-d274e5abbcb1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 07:43:34 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 07:43:33 +0000
Date: Wed, 9 Dec 2026 07:43:26 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH for-next 1/7] RDMA/core: Rename Completion Counters
 object to Completion Actions
Message-ID: <20261209074326.GA7800@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-2-mrgolin@amazon.com>
 <sashiko-outbox-257107@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257107@kernel.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Tue, Dec 08, 2026 at 04:55:26PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] RDMA/uapi: renaming shipped 7.3 UAPI identifiers breaks
>   userspace builds
> --
> 
> commit 85366bca0ab4421a001ad86d5e2e88f202d7a5fe
> Author: Michael Margolin <mrgolin@amazon.com>
> 
> RDMA/core: Rename Completion Counters object to Completion Actions
> 
> This patch renames the Completion Counters uverbs object, driver ops, and
> UAPI identifiers to Completion Actions so that counters become one action
> type within a generic completion action object.
> 
> [ ... ]
> 
> > diff --git a/include/uapi/rdma/efa-abi.h b/include/uapi/rdma/efa-abi.h
> > index 2094b4bcc5cf2..ff927e1945f27 100644
> > --- a/include/uapi/rdma/efa-abi.h
> > +++ b/include/uapi/rdma/efa-abi.h
> > @@ -168,8 +168,8 @@ enum efa_mr_methods {
> >  };
> >  
> >  enum efa_comp_cntr_create_attrs {
> > -	EFA_IB_ATTR_CREATE_COMP_CNTR_COMP_BUFFER = (1U << UVERBS_ID_NS_SHIFT),
> > -	EFA_IB_ATTR_CREATE_COMP_CNTR_ERR_BUFFER,
> > +	EFA_IB_ATTR_COMP_CNTR_CREATE_COMP_BUFFER = (1U << UVERBS_ID_NS_SHIFT),
> > +	EFA_IB_ATTR_COMP_CNTR_CREATE_ERR_BUFFER,
> >  };
> >  
> >  #endif /* EFA_ABI_USER_H */
> > diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
> > index 3e482a4338f9d..b8bd331e8ef9a 100644
> > --- a/include/uapi/rdma/ib_user_ioctl_cmds.h
> > +++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
> > @@ -57,7 +57,7 @@ enum uverbs_default_objects {
> >  	UVERBS_OBJECT_ASYNC_EVENT,
> >  	UVERBS_OBJECT_DMAH,
> >  	UVERBS_OBJECT_DMABUF,
> > -	UVERBS_OBJECT_COMP_CNTR,
> > +	UVERBS_OBJECT_COMP_ACTION,
> >  };
> 
> [ ... ]
> 
> > diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
> > index 0abcbf1c39734..63734ca155182 100644
> > --- a/include/uapi/rdma/ib_user_ioctl_verbs.h
> > +++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
> > @@ -312,13 +312,13 @@ enum ib_uverbs_comp_cntr_modify_op {
> >  	IB_UVERBS_COMP_CNTR_MODIFY_OP_INC,
> >  };
> >  
> > -enum ib_uverbs_qp_attach_comp_cntr_op {
> > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_SEND = 1 << 0,
> > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RECV = 1 << 1,
> > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_READ = 1 << 2,
> > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ = 1 << 3,
> > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE = 1 << 4,
> > -	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE = 1 << 5,
> > +enum ib_uverbs_qp_attach_comp_action_op {
> > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND = 1 << 0,
> > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV = 1 << 1,
> > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ = 1 << 2,
> > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ = 1 << 3,
> > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE = 1 << 4,
> > +	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE = 1 << 5,
> >  };
> >  
> >  #endif
> 
> [Severity: High]
> Does renaming these UAPI enum tags and constants in place break userspace
> builds against updated kernel headers?
> 
> Although the numeric IDs are unchanged, these UAPI names already shipped in
> Linux 7.3 via b3818ea4ad1e ("RDMA/core: Add Completion Counters support"),
> c1c13e596f65 ("RDMA/core: Expose Completion Counter capabilities to
> userspace"), and 0e8e94c15091 ("RDMA/efa: Add Completion Counters support").
> 
> Removing UVERBS_OBJECT_COMP_CNTR, the comp_cntr method and attribute enums in
> ib_user_ioctl_cmds.h, ib_uverbs_qp_attach_comp_cntr_op in
> ib_user_ioctl_verbs.h, and EFA_IB_ATTR_CREATE_COMP_CNTR_* in efa-abi.h breaks
> compilation of existing userspace such as rdma-core against newer headers.
> 

Agreed that renaming keeping binary compatibility is acceptable.
https://lore.kernel.org/all/20261126161723.GU774860@unreal/

Michael
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208163818.18476-1-mrgolin@amazon.com?part=1
