Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653991;
	b=DSuqHb31ceOhGuhhxE4j6P64zAoOYq7b4KA1c/NnG0zHDj0eLHcz9S/ZP6uVzLVu7dnw
	 e/lPL9kHM1kBWj2rZPAp0GxhBtDpoq+ghMHuNkfWg97kuCignlIkVeFRVZyMix5nwrk5O
	 Y6VtG84m/T5A3c0NpGL7RBKN/j+IElKnF0duQmvLQW1a/r9MSb9wzk6N2eaPO5ywtGM6V
	 48vjrmzc88KeBCO2OERxpkdpmVU94FBP6Q20jkjkZSzcj3cqqiLGYZ5jkklV+cTAvt5eS
	 vy85pkAhKq2WrgFDbnGhqPSlk1fAHMq9pCE/FRKbo9nXdUFn7usHXb0GPb01Y9M8KtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
	b=y6NvwHonU/mZGYt6GxE4zQrzdsh49U8eAYxpm/QJsgJYS7VHPs5Api1ddkPJwrSJ2m8E
	 /m4Wzpra1QjuAqdE1dxmN0f3oFIIfCqFE/QJpGbCJcKc9MMnlB1TJBelLSLKeQT8l/1JW
	 Fh8OShDcV+RQhh32wunmrlR/YfY3aiTSo2KEX1lUOQ4lT8uudNKfF+mFDYj5WTIJU6kub
	 fstcSVdRTKqP1OgLR0RotUdF3cNC0VWhkNJkkxmlFKXxTTfhtVvxyfrbMnrfni7pTk/Z0
	 jOtyVr5CqQFrVVTO23qFkKvjBmCzaT2UaskZZDZxJEhni1YgQy5EMPzwpjkUh29tJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TYc/tVj9";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7344F606A684
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 18:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7344F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYc/tVj9
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so744081485a.1
        for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 10:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798653989; x=1799258789; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
        b=TYc/tVj93k1uFi50xuVUcGM4d6HqW7olnwuDXBh37bHbgWpHHhjgU6HIjgtc1YJGEw
         UbZmiQTP46B6658pJOrkxhhznRm1xgfyUrab+8w2mDPahqBVZblOXLtINlQyjjXS/ij0
         YcBb3mD4/x2eAMIOdrmr98FsJquqFjaKVgg0wWWj3Hyo6uQ81dDLgKnHHRXR0HKNaZTk
         RPZ+Z0GP5xEFioQHvAURqo07Z9RdT9QyTwqaHLsuCouyTpaP+aNFl5KpttyacBeHuxB1
         B7utOzQBBaVa3u35SU7j+4dTQD24ekpKn/tBO1x1P1pgYlAEI5qDUxPBcFte4T/bjWb6
         BWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653989; x=1799258789;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEX+6K07K46n42qF9U6a2kF2KwTOBoWeajeQOgSwesI=;
        b=a/oY6xY8F9m5TjIak5jQZ1GCqF4AwrZTorGyx7AZwaK44mTzBD1O9sTNmbkmI+y6O5
         1SfDN4NNeagk1daVrFTulB3H8QlGQqVeFmgNUsaAbTfTlBi82akVovqfsvf9x1e43Mmj
         427Iy0I4kgsxg0tU2+8zB3difIE4IsBfZzwttrxTKOEafZjsTqN2yyIjIjaNy+VSr9WV
         RJGEv9dyqPc205B3ILy1n62Jha/oLPDlhvKT3NdnVWr99QrCqLCFSl0w9xjtzWgEZKmj
         OZU4VqRTo0IpiKHTssS1ad8uN+vcBGQ+U06sJci/gKojNr+VEz6qmUcHQVh/4fw71qtk
         LKKw==
X-Forwarded-Encrypted: i=1; AL+hErFP3dEZr3JPnh02P7fVfy9OdAwnzACmmCZ1DCoirQvQhFEFYCkMDG2gk9PzV3I/3B0dXePphf5JWKOs@vger.kernel.org
X-Gm-Message-State: AB4q+uH61wtZsCsOFUgAYydD1m5IrhTsid3qGUlf8quia1TvJV+xriDq
	LnPJ415BuY2uOykldeNgwJ/HWDxTm4ZwXzZv+hDIOLWckBAEDq020hDkWlMhZXhAyJVdwiV2kDO
	lYI3/5TZ2eg==
X-Received: from qkhm10.prod.google.com ([2002:a05:620a:220a:b0:953:5f8b:3403])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a28d:b0:94c:b660:d28f
 with SMTP id af79cd13be357-9562b554921mr3418809085a.18.1798653989097; Wed, 30
 Dec 2026 10:06:29 -0800 (PST)
Date: Wed, 30 Dec 2026 18:06:17 +0000
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230180619.3046891-1-jmoroni@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230180619.3046891-2-jmoroni@google.com>
Subject: [PATCH iwl-net 1/3] ice: Set DMA max segment size and segment boundary
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	david.m.ertman@intel.com, brianvv@google.com, decot@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

The PCI core sets a default 64K max DMA segment size and 4G segment
boundary for every device. irdma shares this PCI device with ice and
maps user memory SG lists against it. Currently, irdma sets the max
segment size to UINT_MAX when it registers the IB device, while ice
may already be doing DMA, and leaves the segment boundary at the 4G
default even though it does not require it.

The issue is that behind a translating IOMMU, iommu_dma_map_sg() pads
segments so that none of them crosses a 4G aligned address. With
segments of almost 4G, the padded length may not fit in the 32 bit SG
length, in which case the mapping fails with -EINVAL.

As a result, RDMA MR registration can fail if the memory has large
physically contiguous ranges, such as adjacent 1G hugetlb pages. When
the padding does fit, it leaves a gap in the IOVA range, so
ib_umem_is_contiguous() returns false and the MR uses PBLEs when it
would otherwise not need any.

Fix this by setting the max segment size to UINT_MAX and the segment
boundary mask to ULONG_MAX in ice_probe(), before any DMA can start.
This avoids changing dma_parms while ice is already active, and allows
the existing dma_set_max_seg_size() call to be removed from irdma once
all of the parent LAN drivers set it.

ice does not map SG lists, so the segment boundary mask only applies
to it when a buffer is bounced through swiotlb or with some arch
specific IOMMUs.

This was identified by inspecting the other irdma parent drivers after
encountering the -EINVAL MR registration failure on idpf. Compile
tested only (W=1); not runtime tested on ice hardware. AI was used
to assist with auditing the LAN DMA paths and drafting this commit
message.

Fixes: f9f5301e7e2d ("ice: Register auxiliary device to provide RDMA")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/net/ethernet/intel/ice/ice_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 01f535abf897..7612b553955b 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -5178,6 +5178,9 @@ ice_probe(struct pci_dev *pdev, const struct pci_device_id __always_unused *ent)
 		return err;
 	}
 
+	dma_set_max_seg_size(dev, UINT_MAX);
+	dma_set_seg_boundary(dev, ULONG_MAX);
+
 	pci_set_master(pdev);
 	pf->pdev = pdev;
 	pci_set_drvdata(pdev, pf);
-- 
2.98.0.rc2.307.g244b56dba8-goog

