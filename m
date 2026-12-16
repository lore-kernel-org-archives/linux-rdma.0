Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406608;
	b=oB8aBFCKqsYhEf9hctwTcg8FcxW3LsWzYMnmqdYSRER3aPSOayHLgxtIBmZrl+O7CDsJ
	 oJ45ivCxxI137FyziSvMTQwNeUgTOEk8bBCPYyxnDhHEC2VGIfumblmCBU4DU/Avl53Gl
	 MvqFUf1LlLQ5EGCQhBYLH2/l6p7DlfW2YxvUsJsrIjrWPRdxPTRb00f9jczwT8vG8bAQc
	 IiBO1XPbon46+BRy5re4OMTckson0nWWJQ77W9rUaEmxmKdvXBaPNN1P40aSH6pA+lS2E
	 YVk2qyCipXd3190i+C2k89uZ3f95PwgonbdLHUZHvmNNUImPgTkV+4x8bP1sAVMv0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406608;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=wxXR6TIGI1ShMqdX2knbrkhejBPSXsyUdsYskgWW7+I=;
	b=wK8GknHTj8C/Ypk5cR8IzDJ/eSqp9i7rDFSTpzKBWIcenK2/ra4B7jC/Mph8RA+ORVcS
	 KwJ77DLQgKwgPlUYGerxQMYjrQQ4bKcx9bcPcMVDJqTPiSU7QtpIbnw/VnBp2Wh4A20PS
	 u59r9PrVeTLq0IRnzjCGMOR2wG5DjBkfkCpOMy9QB2F1h96uZWfctJqBeZILAaKYsPVJI
	 RImLXok8q5mosTj9MTgK19AjSYLv4PzgqxD7qWbwTPz/+G4bmsi4I+gpoWMgWI+D0aN26
	 GDvbwItKM040Vs7t1qxR7pkJ14rRcAhe92voD5JZJhvzJH6xf+oQZP23ohNv6/M8Wzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=inRVI6wO;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE23606A31D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 07:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=inRVI6wO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797406608; x=1828942608;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wxXR6TIGI1ShMqdX2knbrkhejBPSXsyUdsYskgWW7+I=;
  b=inRVI6wO8TNc9fFypQJWudx1/pl9/f6tBkbsSAPuXfrRq0xDDX4q1s5y
   r/4DsVuLmPI42VAXAZ/Bos+dAUPUYiR9FIT821Ghm2AlaXlSrmbV+B9+n
   LpoorFZOp82uVMjnoHDaAsV3bJR2s+6xHqdHxaXLr7HtjzB6HglTPNB3j
   iDBViRtuVjwF/Gzp3D4kpmRopDSDBG8SB1LX97YlkrKucjwrRFtOLUVyu
   z+wZLgOsHEkX/uTH7Op3fbAcQkGKeWwki8YvjFJUq6lK7X8DL+eYEKvsk
   JJJnOSNtJdwq9xQEvNcYb3Wj3x3a+AtaADDBCDFIYx+sxoGdmlIP/njSG
   w==;
X-CSE-ConnectionGUID: ibNDUbBtR22Fq4og/3VKdw==
X-CSE-MsgGUID: Ae393horQpuOOCIHc+nzzw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37180634"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:36:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:10942]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id b1bc4548-032b-49aa-a149-346d6daf99aa; Wed, 16 Dec 2026 07:36:44 +0000 (UTC)
X-Farcaster-Flow-ID: b1bc4548-032b-49aa-a149-346d6daf99aa
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 07:36:44 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 16 Dec 2026
 07:36:42 +0000
Date: Wed, 16 Dec 2026 07:36:33 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: Leon Romanovsky <leon@kernel.org>
CC: <jgg@nvidia.com>, <linux-rdma@vger.kernel.org>, <sleybo@amazon.com>,
	<matua@amazon.com>, <gal.pressman@linux.dev>, Ilia Kolominsky
	<ikolomin@amazon.com>, Yonatan Nachum <ynachum@amazon.com>
Subject: Re: [PATCH for-next 7/7] RDMA/efa: Add memory Completion Actions
 support
Message-ID: <20261216073633.GA36004@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-8-mrgolin@amazon.com>
 <20261215152020.GE32164@unreal>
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
In-Reply-To: <20261215152020.GE32164@unreal>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Tue, Dec 15, 2026 at 05:20:20PM +0200, Leon Romanovsky wrote:
> On Tue, Dec 08, 2026 at 04:38:18PM +0000, Michael Margolin wrote:
> > From: Ilia Kolominsky <ikolomin@amazon.com>
> > 
> > Implement memory completion actions and work request triggering. A
> > memory completion action pins its target buffer, which must be
> > physically contiguous. Enabling work request triggering creates the
> > action on the device within the given protection domain, and the device
> > returns the trigger id that work requests carry and an action handle,
> > which the driver keeps for the destroy command. The core allocates every
> > completion action with a single driver object size, so keep the work
> > request trigger state common to all action types and the counter and
> > memory action state in a union, and destroy an action according to its
> > type.
> > 
> > Report work request trigger support, the maximum number of actions and
> > the work request types that can trigger them through the capabilities
> > query. QP creation accepts a WQE feature block configuration - an
> > enablement bitmap and the offset of the action descriptor within the
> > WQE - determined by the user space provider, which owns the WQE layout,
> > and passed through to the device.
> > 
> > Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
> > Signed-off-by: Ilia Kolominsky <ikolomin@amazon.com>
> > Signed-off-by: Michael Margolin <mrgolin@amazon.com>
> > ---
> >  drivers/infiniband/hw/efa/efa.h         |  24 ++-
> >  drivers/infiniband/hw/efa/efa_com.c     |   8 +
> >  drivers/infiniband/hw/efa/efa_com_cmd.c |  73 ++++++++
> >  drivers/infiniband/hw/efa/efa_com_cmd.h |  31 ++++
> >  drivers/infiniband/hw/efa/efa_main.c    |   2 +
> >  drivers/infiniband/hw/efa/efa_verbs.c   | 232 ++++++++++++++++++++----
> >  include/uapi/rdma/efa-abi.h             |  11 +-
> >  7 files changed, 346 insertions(+), 35 deletions(-)
> 
> <...>
> 
> > +int efa_com_create_action(struct efa_com_dev *edev,
> > +			  struct efa_com_create_action_params *params,
> > +			  struct efa_com_create_action_result *result)
> > +{
> > +	struct efa_admin_create_action_cmd cmd = {};
> > +	struct efa_com_admin_queue *aq = &edev->aq;
> > +	struct efa_admin_create_action_resp resp;
> > +	int err;
> > +
> > +	/*
> > +	 * The command carries the length of the target buffer in 32 bits and
> > +	 * the write size in a byte
> > +	 */
> > +	if (params->length > U32_MAX || params->write_size > U8_MAX) {
> 
> Please send a follow-up patch that moves this check to the caller. This is an
> internal function, so it should assume that all parameters are valid at this
> point.

Right, thanks. Sending this fix with a few additional minor
improvements.

Michael
