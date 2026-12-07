Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610546;
	b=YfeyztLFlDtkXtmL9MFkgr357Ip1wOmTp0Ucex4PzqaWXAQnl8LzopNjTC8PUczKQA5+
	 q8rTn2AXddX4tjjni0Ohh+g0UaYOp4aKfsdoEdGIKQ0Xf7Sf0JpI+mfZv3I9n7Pnx/C9N
	 dPF5qm6Sv1OAwGC1s/Qu3lyh5RxJy6v2Xw6JifvV6LV/dxf+agH+rOL6/+PmSjEuVX7oZ
	 upiplXBhPq1VCHbI1YrGZe9PNYX6tIHxRms7nlMyDb06YgXV+JNls/Ii7gutE4xwJKy7+
	 1bYopmkoq7VOA0TKeK44nps58d4qW9wPNUdfoyxueUMTHQVYFS3f9Sas5Mq0ZhodMag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610546;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=4/qexFTjUqLhLfe615y2pSDa/ZJ08O7NX3Q2Hr8RFhs=;
	b=z2BHaw62wgCO+VXKTVYRPWQBeuZdvV5Z5jRCBqtZbMPoDl2SgTDfBgXn3cmp8SaMRJoA
	 hJcZi0UzhjlEraK2HSev2r9b6d2CrlMVLfNnfjATQmZFnUDfVS8S0FmCRwdZBreO/Ku0h
	 ZcDeydZcW+Ubb52zQ8CXErjk/nL7dI2hbICBcNprBn07y4zyms4z3yCeMJtvvVUEGuz9V
	 HbJ5rtbGqwGTC/Rdvsx6RW4dGBTFIfP3HtyUBrkGM4lGguWUu2Q4SZUIazW+b7hUW//AR
	 IhaWAR/HZ9+VGbbbp8d37OQE0gb1NmZbvIWJ/yRvvV+vqeBW1KAB4WXXdWRa2XhHvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hAn1mvs5;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A24B7606A31F;
	Mon,  7 Dec 2026 02:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hAn1mvs5
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 29C9A20B7178;
	Sun,  6 Dec 2026 18:29:02 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 29C9A20B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796610543;
	bh=4/qexFTjUqLhLfe615y2pSDa/ZJ08O7NX3Q2Hr8RFhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hAn1mvs5/XzPJ4uiVtUMiej9IqlFQY8OgYLaJntC1/BUloaIZlh+lIOHPIAQOi31j
	 lebIQibXdvKIyy4BhIOA00tZy6tARJ/LCBzllykrjH8TVds/KgRzo/6CBmeKZQA8cB
	 GqJn8RRlyj+ulgTa6TsznbPO9V4gAAtOWCl8pIPc=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@google.com,
	andrew+netdev@lunn.ch,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	kees+treewide@kernel.org,
	kees@kernel.org,
	mawasthi@linux.microsoft.com,
	weh@microsoft.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v13 2/5] net: mana: keep HWC queues until the PF acknowledges teardown
Date: Mon,  7 Dec 2026 02:28:59 +0000
Message-ID: <20261207014108.hwc-v13-sashiko-p2.weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179644540052.3146.227950481764856725@kernel.org>
References: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.2@linux.microsoft.com> <179644540052.3146.227950481764856725@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 5, 2026, netdev-bot+sashiko@kernel.org wrote:
> After DESTROY_HWC fails, does anything ever retry it automatically?

Yes, once on the reset path. If suspend cannot destroy the HWC, resume
retries DESTROY_HWC on the same channel before allocating a new one.
If that retry also fails, the VF can stay bound but unusable. There
is no automatic third attempt. A failed initial probe is different:
no binding survives. Scheduling a fresh probe there can lose another
set of DMA buffers on every attempt. I am keeping that distinction in
v14. A rejected ESTABLISH tells us setup failed, not that the PF has
discarded every queue address it was given.

> What happens on the shutdown/kexec path when this branch is taken?

On orderly kexec, mana_gd_shutdown() calls pci_disable_device(). After
the driver's shutdown callback, pci_device_shutdown() also clears bus
mastering for devices through D3hot. This is the existing PCI shutdown
sequence. Retaining pages in the old kernel does not reserve them in
the new one, and clearing bus mastering is not a DESTROY_HWC reply.
The VF code does not prove that outstanding PF writes have drained at
handoff. I would not claim that guarantee or add an FLR in this patch.

> Only the software structs are kfree()d.

Yes. On final removal after a failed DESTROY_HWC, the driver loses the
coherent rings and both message buffers. An independent hotplug or
failed probe can lose another set. The reason not to free them is in
mana_smc_teardown_hwc(): the VF waits for the response so the hardware
has invalidated its mappings before the pages are reused. An all-ones
read also occurs during reset; neither that read nor the PCI offline
flag establishes that invalidation. V14 keeps the buffers rather than
returning possibly DMA-visible pages to the allocator.

Thanks,
Wei
