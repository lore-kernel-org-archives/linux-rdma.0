Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150543;
	b=ddSyDMi1s+/gN/yGm23GUksCQrtaGYR3NKxFuKyYlzT2OUXaC8D1/F6Y5uYxGY08V3yz
	 PYZyq59M7sPwH3AkmVb5EWHEkAC5fH9a137lskF5pb0mM6kBOUXoYREsFFTfY08/Pq6ye
	 te3o2hDSMHIq+Rf3mqUjqr51NOtGNfNK736r0Klelbyo3i6JmhCXmoWvZzdArRXPAC4su
	 LLkcFitwY20q3jgsLN8iitFnC6aeiQ4ybtcM4xwXJhPzjEW/ktqRPZc7SL0VN//qLsZyN
	 Iv1rFV/ScTzaNkpL1gDBZPoJyEvIrNZVQCaT8RUWoAOcd0ezFS+E8dWhN7/cGwus0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150543;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lMSBaA6FkSdZnQweL/0aYlH0luyWMTmzxRdHIGjJEUQ=;
	b=wYYpYDzGvqAnBxsv1tL8bx5szlBiVaG7P+RUhqwkSO2xPOdJEdZmBmU5djGc5536cdd1
	 nwKPzora7EB05Yl8sHtzCifCvpv/vs1t9wrHzvA10elFZ7h4/rkOCdLW4H5jMa/UhdOc1
	 uhT47aNOLTYX6poQrs0nAD7UF6WZZyrqfcRmlQhh/D/k+xxsb7BKGxHkracLfHfu+O6Sg
	 7lqYsmYp+s1kx8RcH7pg2Nt+jBem8Dg20qKc2WWgEhL7ytEPnQZzMx60cxfT1KmH3shwK
	 xxmt4/z4sJfOtlmjjKdEfyfqMn2pO7M0GIvrP8SqWxwhPrtOVmVOEKz4qvymNdfZdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyBAzp+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2546606A31A;
	Tue,  1 Dec 2026 18:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyBAzp+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABC31F00893;
	Tue,  1 Dec 2026 18:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150542;
	bh=lMSBaA6FkSdZnQweL/0aYlH0luyWMTmzxRdHIGjJEUQ=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=IyBAzp+q7/i68y0bJ1ZaPecwr7skyH3bYq2nbUpfAwyH0uxwtf9NCVyf91H+fLXj2
	 yMWLuLZ9zdLYbhX222aFkLxCEFzKXSq5RH//0p+mklTi4jZdJS3t78Q+rd52d4vXyg
	 W9QC+JSLkvthjzdHkva1jOqqKlzYw91gYWBw8EnBhX9MY8g1n/qvCDY5jfwTGSZlDW
	 JDHgKpcx2jG80IGFW7SCCG5k4+0DRS+gyNB0b/d8HSVUqObTFDexMkpyTdi6E9E/et
	 jIQfzYHfPFgVz82YcGfh7bzZFNm33OZUozbpdcIobzvPdbIoEn5JsIZhsIVsvk5Q6U
	 4lCWIOjFDtloA==
Date: Tue, 1 Dec 2026 13:42:20 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Joe Damato <joe@dama.to>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	netdev@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Wei Hu <weh@microsoft.com>,
	Konstantin Taranov <kotaranov@microsoft.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-hyperv@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net: mana: add UDP segmentation offload support
Message-ID: <aw8VDAr3BotJogKN@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
 <aw8FgmiM7MUFcwSt@devvm20253.cco0.facebook.com>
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
In-Reply-To: <aw8FgmiM7MUFcwSt@devvm20253.cco0.facebook.com>

On Tue, Dec 01, 2026 at 09:36:02AM -0800, Joe Damato wrote:
> On Mon, Nov 30, 2026 at 06:14:09PM -0500, Hamza Mahfooz wrote:
> > The hardware segments both TCP and UDP. In LSO mode it takes the L4
> > protocol from the parsed header, rewrites the IP total/payload length,
> > the IPv4 ID and the UDP length of each segment, and computes the L4
> > checksum from scratch. However, it reports a non-fatal error if neither
> > the TCP nor the UDP checksum offload bit is set in the TX OOB.
> > 
> > Advertise NETIF_F_GSO_UDP_L4 and, for SKB_GSO_UDP_L4 skbs, set
> > comp_udp_csum instead of comp_tcp_csum and seed the UDP checksum
> > rather than the TCP one. Everything else, including the header size
> > calculation in mana_get_gso_hs(), is shared with TSO.
> > 
> > Advertise this change to the PF with the new driver capability flag
> > GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD.
> > 
> > Tested between two Azure Standard_E372is_v7 VMs on different hosts,
> > where the MANA device is the VM's only network interface. The changes
> > below are relative to the same kernel with tx-udp-segmentation turned
> > off.
> > 
> > udpgso_bench_tx, one sender pinned to a CPU, 61600 byte sends split
> > into 1400 byte segments, median of three 10 second runs:
> > 
> >                  throughput  CPU per byte
> >   IPv4                +307%          -84%
> >   IPv6                +348%          -84%
> >   IPv4 zerocopy       +498%          -80%
> >   IPv6 zerocopy       +190%          -79%
> > 
> > CPU is the user plus system time of the sending process. With USO a
> > single sender is no longer CPU bound. Its throughput varied widely,
> > both within and between runs, but its CPU time per byte did not.
> > 
> > With 8 IPv4 senders, each on its own core, the total throughput went
> > up by 432% while the senders' CPU usage went down by 51%. With the
> > default 212992 byte send buffer, a socket can only have about three
> > such sends in flight, so the rate also depends on TX completion
> > latency. With net.core.wmem_default raised to 4 MiB, 8, 16 and 32
> > senders all came close to the VMs' network limit, with 604% to 656%
> > more throughput than software GSO.
> > 
> > Uploads with msquic's secnetperf (which uses UDP_SEGMENT):
> > 
> >                  throughput  CPU per byte
> >   1 connection         +39%          -48%
> >   8 connections       +104%          -56%
> > 
> > IPv6 results were similar. Sending without GSO is unaffected.
> > 
> > NOTE: netvsc does not advertise NETIF_F_GSO_UDP_L4. On VMs with
> > accelerated networking, where traffic goes through the netvsc device
> > and is then passed to the VF, UDP GSO packets are therefore still
> > segmented in software until netvsc supports USO as well. Where the
> > MANA device is the VM's network interface, as in the tests above,
> > this patch is enough.
> > 
> > Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
> > ---
> >  drivers/net/ethernet/microsoft/mana/mana_en.c | 26 ++++++++++++-------
> >  include/net/mana/gdma.h                       |  6 ++++-
> >  2 files changed, 22 insertions(+), 10 deletions(-)
> >
> 
> Did you run uso.py from the selftests? Asking because it wasn't mentioned and
> it might be worth running if you already have the test environment setup. You
> might want to run it from the latest net-next because I recently added small
> MSS size tests.
> 

I reran uso.py on the current HEAD of net-next FWIW and it's passing all
8/8 test cases.

Hamza

> Other than the nit above about running the selftests, I spent a bit of time
> reading the patch and it looks vaguely right to me with the caveat that I am
> not super familiar with this driver, but:
> 
> Reviewed-by: Joe Damato <joe@dama.to>
