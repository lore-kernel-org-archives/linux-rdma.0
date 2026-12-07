Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656612;
	b=pu5MkpTF5b10xNJyak96QH/KZGwBCrRI19OZ5n4jof0s1fw8SV9Cq3xvs0gPOxTJwVdA
	 51ETVtQP4VdmEpaR/Q0JGT6Pj3Jq52Dv7agDf6+54mNTl3N4nQoH8E2HQwoKmyZSlMsJN
	 ES3E3hzNGH6MUHqKb3e/Bb7972b/Ga6FZc3v85jxP3YElq4vtRLJGhfTfuevj4e5kY2Us
	 TYJBKdTAsLwjsFosV5W+rR28Qe1gUF+mdfYyLXBVBgAfibX31xMUZ8d7eREDCzdIDFpJB
	 HhUq1OZoqw+0vZ1tIMNIkqdpx9FHLyBt95bgFPAQVmH4qz/2XUcEZIFToTcboE/eXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656612;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=MQR1O/22abnuajiZGUozfqPI+haEL22P+9foO3r6FRw=;
	b=JYzKmeJGYdnUvOGj+30qSpR1DvHBsp1b6QVnquweI3cct7kU4edMkSKXb+cmR1kt2tYJ
	 Y8ZiKn/YidthWZENTp6xMXEh6/YUoNGNBOvIldTZo02AZVu69XJ2xnXFTYPYhmXDR5UYy
	 Kq5EpXhwBZCEjm1XSrlTXzG2JAxhd/Xvgwqpg8oUL0JUBYeP7dlnPsKZ5d8GiLb5e2y6l
	 ZcWCn0WC/ANkdYB1UwQ/OxNGOB51rr9lw9JXUazdpm+MUrtgn7mwf18bUzbfAmvFMU3Ie
	 ttf01CCJJze6oxEurx3xSUHua4Qa4zf/LzbFXpLWRQrGuR0T1Io35JgAmNC8RHhvHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=AOfMuDEA;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A0D3606A6A7;
	Mon,  7 Dec 2026 15:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0D3606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=AOfMuDEA
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6FE6C20B7178;
	Mon,  7 Dec 2026 07:16:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6FE6C20B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796656609;
	bh=MQR1O/22abnuajiZGUozfqPI+haEL22P+9foO3r6FRw=;
	h=From:To:Cc:Subject:Date:From;
	b=AOfMuDEAgciIsmCIKPMv5fA9Qdo2m6OVisIOayVv0PqUrehtHIvl2YbepMTaLAcIX
	 26K1XtQJGd+slG5NFSV6dsurjKtUWIRGbPkupNXS/9N9Way5lgyYjyShWaWA7cEqsk
	 jCiemheWvqVABkgUir2p5lck4wrY40r6rT68QIyo=
From: Wei Hu <weh@linux.microsoft.com>
To: longli@kernel.org,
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
	stephen@networkplumber.org
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	kees+treewide@kernel.org,
	kees@kernel.org,
	mawasthi@linux.microsoft.com,
	weh@microsoft.com,
	edumazet@kernel.org
Subject: [PATCH net-next v14 0/5] net: mana: concurrent HWC requests
Date: Mon,  7 Dec 2026 15:16:40 +0000
Message-ID: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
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

The MANA hardware channel starts with room for one request. Use the
depth reported by the PF so callers can post another request without
waiting for the first reply.

Changes since v13:
- Test the original depth-one channel when the PF omits the initial
  depth or a message size. Do not retry at a larger depth. Honor
  each size that was reported, including for RDMA page batches.
  Validation after replacing the queues is unchanged.
- Clarify PCI reset and rescan handling and simplify the reset exit
  and request-slot cleanup. No change to DMA ownership or timeouts.

Built the MANA Ethernet and RDMA targets with GCC and Clang. Bounded
host tests covered incomplete initial reports, bootstrap test failure,
rebuild validation, message limits, RDMA teardown and PCI recovery.
No new hardware or performance testing is claimed.

Previous revision:
https://lore.kernel.org/all/hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.0@linux.microsoft.com/

Long Li (5):
  net: mana: validate the HWC doorbell before ringing it
  net: mana: keep HWC queues until the PF acknowledges teardown
  net: mana: protect the HWC response buffer until the sender returns
  net: mana: support concurrent HWC requests
  net: mana: use the reported HWC queue depth

 drivers/infiniband/hw/mana/main.c             |  15 +-
 drivers/infiniband/hw/mana/mr.c               |   6 +-
 .../net/ethernet/microsoft/mana/gdma_cdx.c    |   6 +-
 .../net/ethernet/microsoft/mana/gdma_main.c   | 167 ++-
 .../net/ethernet/microsoft/mana/gdma_pci.c    | 118 ++-
 .../net/ethernet/microsoft/mana/hw_channel.c  | 958 ++++++++++++++----
 drivers/net/ethernet/microsoft/mana/mana_en.c |   4 +-
 .../net/ethernet/microsoft/mana/shm_channel.c |  58 +-
 include/net/mana/gdma.h                       |  19 +
 include/net/mana/hw_channel.h                 |  56 +-
 include/net/mana/shm_channel.h                |  10 +-
 11 files changed, 1119 insertions(+), 298 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
