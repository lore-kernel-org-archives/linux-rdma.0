Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125131;
	b=5m3gEfE5gwuSUZ4iTrOVUMO+PqzfudV+erakyA59DS+Via2BnNKlFmcUapZNpMD08FQn
	 mDvXfUq52o8eOqj+SC50hB3oAQtak2J+MejvR0BlObmoLHx7cUOpvym9C3Bgt6SamaOo0
	 qqDxZnpfAUCTyZTylR1j24OhDOXK5hQkrdIBHhLgTYs+glwf5aJOeAMgyxRN/0XiLfX11
	 hlkJW1UrPB09PoCYaU1dWTUOPkW7scH2VukMyND6LKrUb2uzgXgq2LuZl8HG1rDPFfs0D
	 l7uKN62kQK+XRoWZpTDs9DcxyViIN24f+hZ7kvjqQ/UMqnACXsDsCUg0QwhzhIfcHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125131;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ivetbSwBUgwgWzEmuvmrTkro8v2NMHcATSVRJfT3aAw=;
	b=KyKoXw+0N85hRK6L/tp6ViSbin7Y99f46CyS2iSdzfuxeXbjFEYiGJb/9FidqLVPtNXz
	 NyBWE5RUSLq65DLT7tXoboiYjlAmjzRQKJADGusEp1RcRCVD7FYVc+gbGVcKpOQXAt2on
	 40yBBJy8TLjz74YHVjcVMQxlibLE0nrn9JvvFHdQilmdrysB8QHNkctGsRQmfePb5oema
	 G3fKbke7RYbvxEDgwB3vo5MCAiA9Tz6sE2aPYEAGMB8x2a8zCbb7OVOGSJ2zmu2qd5Xac
	 ZS1Fs6L9FT4D70lV7vJzeaWieQ9OXFqfTs6jbMg6K8a9HaY4BK+1/yR+oyQPT76vhqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=LVFksjmy;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613EA606A33E;
	Thu, 24 Dec 2026 15:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613EA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=LVFksjmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ivetbSwBUgwgWzEmuvmrTkro8v2NMHcATSVRJfT3aAw=; b=LVFksjmybsL16o02Z9Yh04Uslk
	5D4ImqCpy8iIezE7TGT2ArCdvDbcn0cafOVARHznibY5mZxGf+VtL1/SNaNGs6pHVulBofXmVo/4V
	hkGuGXAu+9VtC2jXGDuJkq/JrMWawLu1twNGPj0PrQi+cn7UCo3XW6CMWE8YoBsYYraQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgkU7-006vRD-IN; Thu, 24 Dec 2026 16:12:03 +0100
Date: Thu, 24 Dec 2026 16:12:03 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: netdev-bot+sinfo@kernel.org, "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	linux-rdma <linux-rdma@vger.kernel.org>,
	linux-s390 <linux-s390@vger.kernel.org>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>, netdev <netdev@vger.kernel.org>,
	linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Message-ID: <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
 <179804598243.14107.13184745656134319779@mail.gmail.com>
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
In-Reply-To: <179804598243.14107.13184745656134319779@mail.gmail.com>

On Thu, Dec 24, 2026 at 01:13:02AM +0800, Ruofan Zhu wrote:
> Hi,
> 
> Thanks for the note. The missing information:
> 
> - How it was discovered: found during a source-code audit of net/smc
>   (static review of smc_cdc_msg_validate() and link lifetime handling),
>   not from a production report or syzbot.
> 
> - Triggered or theoretical: triggered in a local QEMU/KVM guest on Linux
>   7.4.0-rc7 with KASAN enabled. A custom AF_SMC PoC establishes an SMC-R
>   connection with two links, uses a userspace tap relay to rewrite a
>   link1 TEST_LINK_V2 RoCEv2 packet into a CDC SEND with
>   failover_validation=1/seqno=1/token=2, and closes the victim socket.

The reason we ask if triggered/theoretical is to determine if it
bothers anybody and should be submitted to net & stable, or in
practice never happens and so should be for net-next.

Yes, you have triggered it, but it seems like you needed excessive
hacking, so it moves into theoretical territory. Do you see a way to
trigger it in normal everyday usage?

	Andrew
