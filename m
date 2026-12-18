Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608693;
	b=m5LfiyqJOueTQZRrWpBywtxGg//py4t4kV8LAn+SD5li3PPqvBVQphU2JJPMycjcE84Q
	 RiDtPJhc8+0ul0bsq3kgWgkJL7NPw9CLs+Z+OzAsEJt6NTxsnvWuiR8p/du0X+e1UkTFc
	 vJUEUg1Ymhy/kvNbFzuf3uzywkrVTcP1is7ZTi2jL1iFOn73mK7hymEeyyJ6D+gQ6O7Yo
	 h04hnlK9l1g9kYlqqyQfVelgRloWoWKu0IuvW5lgyS1sVRj9ro64vZT/EULYFjZC9sb4x
	 iL2n39catz1KVcis4Ml0Bcf2RyuczkY55T74V+29/B+x8R6R1mnCA/YdFn1NByEfhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608693;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=DtZt77iJR32lTzJqvU89WFRAOT4RMeM3IuujKl+Pn5Y=;
	b=zTKx+l/DrM5ZlK04m7UwDJJla5vfdvjc7tmwa6KrZMECgeNiS9twhF6j/QPJeaNVtR7B
	 j9haFxJJILOVdVut9G/FFvRDS/pVNtx9U2/BHyhHd68z5DkbvsuemXM2XLhEogRTVx3o0
	 Mdrkj7OCkH/zhYHivtnqoFP8LV07Skcgcowck0L6V4UpAU2JDOZHIi57k2u9Di/F/mDN3
	 2crd5SGBwbiw6OS6LkLgCbJaxvjfAEnUq+pkIfecZcUQQVt3eP63UKGbThY1nJ5ckV1+w
	 QtaMLVLbjSnp3OEDJg0RKWyhJwvcHZDBUGXY3KqFLx24ser2oKmhCw75fN/KUMMY3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mk7LLQ+n;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A18606A32D;
	Fri, 18 Dec 2026 15:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Mk7LLQ+n
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 81D12807EC;
	Fri, 18 Dec 2026 15:44:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id BB0E82000E;
	Fri, 18 Dec 2026 15:44:49 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:44:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Torra Sowmya <sowmyatorra@gmail.com>
Cc: dennis.dalessandro@cornelisnetworks.com, jgg@ziepe.ca, leon@kernel.org,
 linux-rdma@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] IB/hfi1: Guard SDMA sequence trace events
Message-ID: <20261218104448.110fddb3@gandalf.local.home>
In-Reply-To: <20261218064908.5448-1-sowmyatorra@gmail.com>
References: <20261218064908.5448-1-sowmyatorra@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: BB0E82000E
X-Stat-Signature: xfkp7kr4ue45nuqj5ffktehiprujykwh
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18ACAIIBxTlCNZu+hjRQcQ9s9qk96BUCWs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=DtZt77iJR32lTzJqvU89WFRAOT4RMeM3IuujKl+Pn5Y=; b=Mk7LLQ+nN9IkJp3EnYDV25uW0Twy1BmdRXsTrYS5uHengH/tyg8rJvXlpNGaKU4/iD1Alms4noKYmTEvXmq+7x3yrJifcMKqWpqj6P2FV3MTrjR5K+8m0/hZF7rRoiR1q+VbY+ZIEYBUyKTIJ5O7Hzk0VMLfZtfkx4EjQr+xjq4=
X-HE-Tag: 1797608689-919376
X-HE-Meta: U2FsdGVkX19lNhSmlbcN6iwvYGlGcqyBs+pWUyq4JTMXsckMM/PSHDk34a04QrtF0cvPQwBBVNjPmk56j09bU6bEsDxyEimpzhClY8KLLbsQSTwvh17JxHbjZD4oDZP1ZPjuHEeKL4EWDNslMdk8rkiUIOU3HG7eOPtr2ftzG1y7DXEdzl/NinfIt9yK/zytJ7KDABoH8KpoBUHRIhDT54ediN+nCmfKkK4giZCAhluXdnAumQV4P56/sGwYRHbKkWuNVK0Clxhl1nBJjsqeDZ0wp8BdlXmE+CPeDbza8iVzlFGZjLoSydN4mcA8Bgsp20s18bjuK/l5neaR+VoEYLpQKefKr9y28wnycQa7dbvHc3xFKxn2I2CVZojoj+Nh+zDrvUBlQarSsnYU/B7PnQ==

On Fri, 18 Dec 2026 12:19:08 +0530
Torra Sowmya <sowmyatorra@gmail.com> wrote:

> Commit 7724105686e7 ("IB/hfi1: add driver files") added the SDMA
> sequence trace events without the CONFIG_HFI1_DEBUG_SDMA_ORDER guard
> used by their callers. This leaves the events defined when the option
> is disabled.
> 
> Guard the event class and its two instances with the same option.
> 
> With the tested x86-64 configuration and
> CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
> 2425 bytes in trace.o: 1449 bytes in text and 976 bytes in data.
> 
> Fixes: 7724105686e7 ("IB/hfi1: add driver files")

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve

> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
> ---
