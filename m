Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288205;
	b=T5Jl7QUBwJ1ZpnhKWmPMXWc5YfDickWr5pFa2a62N8x1VBlZv7ijdwyitlexa8Klb53x
	 qAQ7dDtOXaGljaIuuYxhTfKZubZByGl8DJHce5R0I/wd6/9qhYVIRCw3A5mAOixd4YOWN
	 D4YNSqRkkwzeiGclbd4Uvy8Gv+9IxlL59LgHgYOWLSTT9YGikqErY8FsoJYKxiho8ygP7
	 xXlcbDlwEHXVa4khsmKjZzFQ/1rFnMCSLbV7IQu10JBgXAlNyhMrKZ3nKc/BRLiGklFLO
	 Y9tOleLaq1njSZZ27cYjqSQoLKGCVBXjAk4fvVTIwvMGTyME62KfLil3v7W3FL/clnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288205;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=0UP+mkop++ZDjNHA1PgcXGnu13IDrE8brZ1AS1vXHEQ=;
	b=Y3r1fSqwdEiOhTumECJJb3h+R6tGvOMN7ROIs1O3y818GreipSOe60r3qLg8RyVWrGRM
	 k0NvP65FYPjyTPB9BfpWYQGrEfUaKE7IVrcuMA1hle+qzvD/ty38Oy4OFNNGI2uJL/JqC
	 usUzne+DqSkCvASUfv7LQCFZM3rYWLFYhKSuQlpQwTMuDWHt3uVSIqCvuNMcAlZSXnb8B
	 WJPUSNQt42VMLlwH3hmNvUbi2M2Rup8HhVdOPZjwLibbd0TXwRv3v7Ks+IPVG2pcOu41S
	 9DYvJ4qKEvsjCsY1waX/Zw1WvHD9e2Ksyc4HKbC2rUaD0uAu8Pl/ZT7jWq3D4H5yWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NLUc2DDm;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B4D606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 08:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NLUc2DDm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796288205; x=1827824205;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0UP+mkop++ZDjNHA1PgcXGnu13IDrE8brZ1AS1vXHEQ=;
  b=NLUc2DDmDstL5OoxkVRT6+jZd/FYJzEG1dAf7IPY8nDkzqbgwv4KXECs
   J5lFoi+azkne1uYS+vomLmIGCUD0TPVtckNaxbQ8hPL97yCD9Rudp9D14
   NLGJGHOKy0fm+FJCoWGv2ejTtbk7bGw01t7eO0cCohFExtTbNf004vdpe
   1nQIlzfCe1WjneYsZ4uV3+fXOCtb3/Wph2jir2++tu2SdwJVJgicV859a
   D8Ey1LSaoD5xKmoCEi8xxSN6a3RLLipa5ruzKAlA9cZGOmRk2g1BdXtoF
   3XJm6rxdSsOS7xvGu5dtarUbYE1dJQru8yYztXsllmeUdHp6hEA89xsjO
   w==;
X-CSE-ConnectionGUID: XgcnsHcoSPawzunZe2MGTQ==
X-CSE-MsgGUID: VuBKeQZhTFGV9aoB0WjfMw==
X-IronPort-AV: E=Sophos;i="6.27,248,1787011200"; 
   d="scan'208";a="35760172"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:56:42 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:14933]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id bdd109c2-2202-4bd1-a7bf-49fbb3bd49b1; Thu, 3 Dec 2026 08:56:42 +0000 (UTC)
X-Farcaster-Flow-ID: bdd109c2-2202-4bd1-a7bf-49fbb3bd49b1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 3 Dec 2026 08:56:41 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 3 Dec 2026
 08:56:40 +0000
Date: Thu, 3 Dec 2026 08:56:33 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: Gal Pressman <gal.pressman@linux.dev>
CC: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>,
	<sleybo@amazon.com>, <matua@amazon.com>, Yonatan Nachum <ynachum@amazon.com>
Subject: Re: [PATCH for-next] RDMA/efa: Report device node description
Message-ID: <20261203085633.GA14440@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
References: <20261202164210.4904-1-mrgolin@amazon.com>
 <2b274930-4472-4cfd-974b-515d54957fa0@linux.dev>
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
In-Reply-To: <2b274930-4472-4cfd-974b-515d54957fa0@linux.dev>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Wed, Dec 02, 2026 at 07:11:52PM +0200, Gal Pressman wrote:
> On 02/12/2026 18:42, Michael Margolin wrote:
> > +int efa_com_get_node_desc(struct efa_com_dev *edev,
> > +			  struct efa_com_get_node_desc_result *result)
> > +{
> > +	struct efa_admin_get_feature_resp resp;
> > +	struct efa_admin_feature_node_desc *nd;
> > +	u32 buf_size = sizeof(*nd);
> > +	dma_addr_t nd_dma;
> > +	int err;
> > +
> > +	BUILD_BUG_ON(sizeof(nd->node_desc) > sizeof(result->node_desc));
> > +
> > +	nd = dma_alloc_coherent(edev->dmadev, buf_size, &nd_dma, GFP_KERNEL);
> > +	if (!nd)
> > +		return -ENOMEM;
> > +
> > +	err = efa_com_get_feature_ex(edev, &resp, EFA_ADMIN_NODE_DESC, nd_dma,
> > +				     buf_size);
> 
> Surprising it's the first usage of the control buffer and it actually
> works. Is it needed because there's no room in the command response?

It worked as is, so the credit goes to whoever wrote it :)
And yes, the response only has room for 56 bytes, so the 64-byte node
description needs to go through the control buffer.

Michael
