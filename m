Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802605;
	b=xn2sItuUS26VIEpDjRR0x5uVDpw+cmNkW/RM4A7SYs+eYLv7+T4D8Bm55c0NmUF8tLSW
	 Ezu5WfDjK9pl76/tCbPq1xgLss4vLY4qQpYj5bBqF7fPUzGKSgl8A4W/4/k7IHAsqdxnC
	 wFlhm8fpoDqiUr2FcclQ649tKuGtfVcE9mEsPHrUqHlJeQ+6Lsm1nsqLJ2/qge3Yk1xev
	 dfWqRCvA9e8t0KXDwoErqY3s0f/6c7QEsCJpdlKzWLxmIOAdDwZvy4JKHsfF0lwsM85u+
	 xOwB81n2YIIitbBl/WJrwc8hAOiVOgv/i+B8JPHIfPelF1HdFjB8zh/Z1ir4Do6wjdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:User-Agent:X-Originating-IP:X-ClientProxiedBy;
	bh=qvCsarUIIdcpOr4L/EdLDWHyIB6Rlae5UjujbssuxFM=;
	b=1yp4avx5rO++PfFLrJFzjTIHNasmT2FOILjnL/4fMGLz+LaIOh8iPMG+O5loVB1IK7z5
	 C2FohJJ/DbF69gBaD+qhCSdUNUnAylnRixDpn8d0wzqdRPn3xWeI7hKIXsDdHGGL9LwgP
	 ucO/Q40knSNY2KK4dVYFFq4QHNcgz7JiylyH97XoDtWO6FeuQaEJOxXEaEFVcHrW0hCY8
	 eRgxrFpt/RffU5E27XDk1F4J7r9UWPM3U7jwVQSbSc3mxT2ZRzi6jkE7Z2PhqNExxf2Dg
	 gToMbyU3Q23s6BqA/4EJDHUUR4JFIgtWU6IvNaI96C9oIMU//52mXCu9/BeTOcKoobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hISpWcbt;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6746606A330
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 07:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6746606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hISpWcbt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796802604; x=1828338604;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=qvCsarUIIdcpOr4L/EdLDWHyIB6Rlae5UjujbssuxFM=;
  b=hISpWcbtxhhPmMZfAVozI6TazSmWSEd2Yawbuxet+0MJuNiZA4hdyzam
   8lk8uVL0Q//JIeG3feMT5+BE3+rpd4nvcEKxWexCE6tJ7WR1Gg/nRdLza
   Inh/ZWSA3KpptABqxdSV0vlst9JW9a/AyBmfIqEi37eDDsZDHHrZYNZ98
   xUuEj+A8j3NGaPUydqaIOh11aBSDKPzcmTbrIGSh+YJwJKTo7hHOuIwjE
   g7j9cQcZ6yifTI+fTOsX+JlVbt/2mpUcHrrHLlBOXRxi4+IdAuJow6n3X
   nvgHr+4J8uRDsrF5dzBAsn/QHwDs2eiFdhJG5zLyUE2Z86zfWVSJiOyNA
   w==;
X-CSE-ConnectionGUID: AyXtJp6GTsuep4Rw2+8ffg==
X-CSE-MsgGUID: Bc52qGwIQW+SHBNhKmq2Ug==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36121233"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:50:02 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:23619]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id a362e87e-83c1-4398-9647-309eab6d72e0; Wed, 9 Dec 2026 07:50:02 +0000 (UTC)
X-Farcaster-Flow-ID: a362e87e-83c1-4398-9647-309eab6d72e0
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 07:50:01 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 07:50:01 +0000
Date: Wed, 9 Dec 2026 07:49:58 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-rdma@vger.kernel.org>
Subject: Re: [PATCH for-next 2/7] RDMA/core: Allow work requests to trigger
 Completion Actions
Message-ID: <20261209074958.GB7800@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-3-mrgolin@amazon.com>
 <sashiko-outbox-257113@kernel.org>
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
In-Reply-To: <sashiko-outbox-257113@kernel.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Tue, Dec 08, 2026 at 04:56:32PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] RDMA/core: COMP_CNTR_CREATE still requires qp_attach_comp_action
> --
> 
> commit 82ad604a81a8feb6863d489c3c5e44dc06dfd324
> Author: Michael Margolin <mrgolin@amazon.com>
> 
> RDMA/core: Allow work requests to trigger Completion Actions
> 
> This commit adds the UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE method and
> comp_action_wr_trigger_enable driver op so work requests on QPs of a PD can
> trigger completion actions, and exposes work-request trigger capabilities
> through UVERBS_METHOD_QUERY_COMP_ACTION_CAPS.
> 
> > diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/drivers/infiniband/core/uverbs_std_types_comp_action.c
> > index 1c97e785f533b..26f73845ed61d 100644
> > --- a/drivers/infiniband/core/uverbs_std_types_comp_action.c
> > +++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c
> 
> [ ... ]
> 
> > @@ -121,6 +123,32 @@ static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_READ)(struct uverbs_attr_bundl
> >  	return uverbs_copy_to(attrs, UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE, &value, sizeof(value));
> >  }
> >  
> > +static int UVERBS_HANDLER(UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE)(
> > +	struct uverbs_attr_bundle *attrs)
> > +{
> > +	struct ib_comp_action *ca =
> > +		uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_HANDLE);
> > +	struct ib_pd *pd =
> > +		uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_PD_HANDLE);
> > +	int ret;
> > +
> > +	if (!ca->device->ops.comp_action_wr_trigger_enable)
> > +		return -EOPNOTSUPP;
> 
> [Severity: Low]
> Should UVERBS_METHOD_COMP_CNTR_CREATE stop unconditionally requiring
> qp_attach_comp_action now that work requests can trigger completion counters?
> 
> Right now it still rejects counter creation whenever qp_attach_comp_action is
> NULL:
> 
> drivers/infiniband/core/uverbs_std_types_comp_action.c:UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_CREATE)() {
>     ...
> 	if (!ib_dev->ops.create_comp_cntr ||
> 	    !ib_dev->ops.destroy_comp_action ||
> 	    !ib_dev->ops.qp_attach_comp_action)
> 		return -EOPNOTSUPP;
>     ...
> }
> 
> A driver that implements create_comp_cntr, destroy_comp_action, and
> comp_action_wr_trigger_enable without qp_attach_comp_action would fail every
> counter creation with -EOPNOTSUPP, making work-request-triggered counters
> unusable.
> 
> Both UVERBS_METHOD_QP_ATTACH_COMP_ACTION and
> UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE already check their own op
> pointers, so requiring at least one of the two (or dropping the trigger op
> check from creation) would avoid blocking such drivers.

Agree with this point but that's not an issue today and can be changed
any time. If there is v2, I'll drop this check.

Michael
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208163818.18476-1-mrgolin@amazon.com?part=2
