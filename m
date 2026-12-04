Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.2.5.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380302;
	b=cebRrZqCHZtsMjOpx1dbtbIgmOMFrTZoPOiICuyWeB0xfLyD6ul30Q2fxiDusVBzJh57
	 Yg10ZK4N771erZrT5ECYpkV1r7yZRFK9WAwq8dOBI3BodmWQQ3JMac0O6REXh6+3LqZEZ
	 2ZJdSuvi4ikVMDe3x2Lhu32ulRrKpe54/D1ZUl7n90Q/EENbk1YfEG49ZDyRyfuqd52FQ
	 eTBvyqeJU/iHAkxUo8jU47aVxz27+Nf5Qrsc7MWSK8/mbj2RdZ1DWPM04qkO2G5AfE3s0
	 PWOgC4O5os6fB8Sr0++BYM+Bp7J17SEr3/aql5yfmhnknG13WzAFcS5rVQ2tY35pMAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380302;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/DGhaDj+OppKWztxMASwti7sng3/QlU7iXc2yRj6rjQ=;
	b=xrpILSYydu74XkAyiGs8/Ozxr0KNb0mzHOcYTXzVMykyEeJNKPlmjceJ2mm4fYNOZtHx
	 B7Zm5qtequduy4yLZ281uoY3lT/4RS6yIL4dvJ7eaVLbIU4RqKBfwgFTntFD6sGRebYkj
	 sPoQrbkq2v/jI06OySqcJTJefHj2psPRr3qyQIOZcNl6QLWxoea5tH+mX+im2+fOokVZE
	 tKSBps3GTlmB8JKiaODfc8l6n11Bax1OSg5U/twAXlBT9wrZVNN2KmyyCaPaSTPM/kas6
	 lrnBOwonFjRUJ8fFVw7HuwgKK/Y4MiTxX3OF3DvtJ5FJjlu6dPOHhuoRQZeCLSFZx8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=student.uni-tuebingen.de;
	spf=pass smtp.mailfrom=student.uni-tuebingen.de;
	dkim=pass header.d=uni-tuebingen.de header.i=@uni-tuebingen.de header.a=rsa-sha256 header.s=20211202prod header.b="WVYH/bHo";
	arc=none smtp.remote-ip=134.2.5.213
Received: from mx03.uni-tuebingen.de (mx03.uni-tuebingen.de [134.2.5.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91D9606A322
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 10:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=student.uni-tuebingen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=student.uni-tuebingen.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uni-tuebingen.de header.i=@uni-tuebingen.de header.a=rsa-sha256 header.s=20211202prod header.b=WVYH/bHo
Received: from localhost.localdomain (unknown [IPv6:2001:7c0:30c0:d701::af3])
	by mx03.uni-tuebingen.de (Postfix) with ESMTPSA id BD4C620CA5DA;
	Fri,  4 Dec 2026 11:31:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx03.uni-tuebingen.de BD4C620CA5DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-tuebingen.de;
	s=20211202prod; t=1796380293;
	bh=/DGhaDj+OppKWztxMASwti7sng3/QlU7iXc2yRj6rjQ=;
	h=From:To:Cc:Subject:Date:From;
	b=WVYH/bHoczuWxwb4+AFiwO2iU3/LHBM7mcigYpLpWbMbUp3Xm7mVz7vKNE+M7sznA
	 DiDfF1KaKD6Bw0ByzXbTTue2gbo/X3rL+BhpGjJ+xupKWsve5PW2pbH4QRMOvNV9O7
	 eHQoGdTLwwNH0VcL4cwmDGAOaoURckhIBst5OtJIQFYNF8mmJ1tS3B6OUTsC1NTcMH
	 JE84kILPoKwokblmbGrFZFz85BKjiP7CSwsOf2dMMuNQnn44TBbnbw4AYchGIGyUX7
	 dlDuJWuG4NM8L7jGmrl8lHMoQhV7kO7twAULZTL5xOBU1otg1Zvf4FURf3Bovslz1T
	 hoZItdNloCNYg==
From: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
To: linux-rdma@vger.kernel.org
Cc: Jason Gunthorpe <jgg@nvidia.com>,
	Vlad Dumitrescu <vdumitrescu@nvidia.com>
Subject: [PATCH rdma-core 0/2] rdma_topo: Fix two tracebacks around VPD handling
Date: Fri,  4 Dec 2026 11:31:22 +0100
Message-ID: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
X-Mailer: git-send-email 2.50.1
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

Hello,

Two cases where rdma_topo ends in a Python traceback.

Patch 1: if no NIC function shares a CX DMA function's V3 UUID, topology,
check, setpci-acs and write-grub-acs fail with IndexError instead of the
existing "does not have a matching NIC function" error.

Patch 2: if the VPD of any PCI device cannot be read (ENODEV, ETIMEDOUT),
every sub-command that reads sysfs exits with an OSError, even when the
device has nothing to do with the GPU/NIC topology. Before e97c7dcab37f
VPD was only read for ConnectX functions.

Please keep this order: with only patch 2, an unreadable VPD on the
ConnectX NIC would still end in the IndexError.

I found these by reading the code and have not seen them on hardware.
Where they could show up (my estimate): a card or drive in the same host
with a missing or blank VPD EEPROM, firmware that does not complete a VPD
access, or a ConnectX NIC function that failed to enumerate while the DMA
function is present.

Tested with synthetic sysfs data only: -F dumps for patch 1, a fake
RDMA_TOPO_DEVDIR tree with injected read errors for patch 2. Output for
working topologies is unchanged, and the tests in rdma_topo_unit_test.py
pass (run with a stand-in for pytest.raises, not pytest itself).

These patches were prepared with AI assistance (Claude).

Dezhen Lu (2):
  rdma_topo: Report a CX DMA function that has no NIC function
  rdma_topo: Ignore VPD that cannot be read

 kernel-boot/rdma_topo | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)


base-commit: 4b7b208c6ba521aef52c6d6205677cd70942dafd
-- 
2.50.1 (Apple Git-155)

