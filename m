Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341696;
	b=rh8CKKqv/en+2eRptY+Y4w+PhITX/agUZeQgZ3/uoHvbUsi1dSjhiTUC93DOUnBFY7Uq
	 yrlfFMILE0DDsSunBX6tuEsU7Q68BnhJpNe8/pd6eLdlgUtCJZ3B/LpHUbMpparbjsmi3
	 VlBnQ666jZRnoBBZNQsDodVWRZMIhpLDLsnjoWUVdCDpNqAAsligeMsYZ6YL+T93V9m4t
	 kDFcg+d42WXxPQowIirRmk1yl3FuEPSjCxktMds7l+aoGCl7AHRQ+KRpRDs+8f7Es7dCk
	 e3O905DPt2C4nCCLP9jQDRR69Ydf5cjH2Zs+pTeN1N+lKGdY150AoitaXcJrWnr/L+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O8xFOa40RCEykdyB2pxWOHmDb6mUlvaLZlrcaW3DoJQ=;
	b=RoKa2NvmfYzldHf0u4OGMorqjze6Nl8NHuSDQRzhNiGFFG0RlN/azs6LBcAWjDegbQa4
	 sRDifBT5Op9Ch+gWh9bmySw2cXtymOWaFwxuMBr1beCzLZxYbva/CEEgITy7MLYlHoc43
	 PeNdHWbPcWNbOjM9fZnv7a8fnRyB+0S9RYE86fHxe+u5cWVjT93xXkZXVTfgVxIowDfPP
	 CTxFuXbvBbPPv8gX/g/DeZX+uhYwlfVJYVzOfjkim2r/wIEgzmgT8n8bChszsqCwYZBbM
	 yUotjd1QA4pXIG6Pj4XFQaPcMKb3Z9jqAuXoSevOOYDrYe1HnDgsleDsNpqZsnlFg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=l0RtYJyT;
	arc=none smtp.remote-ip=209.85.128.98
Received: from mail-wm1-f98.google.com (mail-wm1-f98.google.com [209.85.128.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A96606A32D
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 23:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=l0RtYJyT
Received: by mail-wm1-f98.google.com with SMTP id 5b1f17b1804b1-4b467581b98so2261425e9.0
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 15:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796341694; x=1796946494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8xFOa40RCEykdyB2pxWOHmDb6mUlvaLZlrcaW3DoJQ=;
        b=l0RtYJyTPPV+rkSbA5Y7qjfuhUcpw+NIAjKT/oHXt/L/qTVRZxMjRjvAZG0IMni3Gy
         4HJGgPDY0rDvEohD5u+9Y2hRCh7sf3gEiSPL6nfKB56Ya68Ktzx2CQ6OGvdqskylQdVR
         GktGhNpEjoYrqM/gtvHB/m8H4fRKnlNoKJ4nnTDbTm9Uu2euhruPF4EAXAr+yDSY9Cdt
         fgtSmPwzwLqnAdVRa1rjtfxHaprdwVFEC4aLX4DgILIfQkHKTsrIiMLY9jn5YoPFlmAp
         0eZNXHzsl0VobtxN+aOuOfj9ifflqtqFHobCGcX10C4Syc4EPEFPNvsmtrzgqcC1QfOg
         4BXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341694; x=1796946494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8xFOa40RCEykdyB2pxWOHmDb6mUlvaLZlrcaW3DoJQ=;
        b=iMCLxQUvttL8ch/h9RZt5KEbyvXZC66lD3xawVWJ0xyGeSu+/gFSR54xzGNJY0in0r
         ZgI5N3vbZbpj3tOlUGWQuUKIB2V+d4DSPQX27iJ6v2Be9qmVnowFI5cKXjuALf1KAl+0
         OE3llmjAcakgOb4PO/2oAeM3sajHwXsfLIl7F2i9GJFd8pN44bBDKSrt0KFFfENr9vdo
         RkQ5ARG90Tv/2xB5+algohRWOUWdUVcNT1ViEORgbxlOjhI+3bc7HSb+sMJDX4VVvEuo
         PdAxkwL839kNp0Ah61X7iZiu0XoNIBKfAckjNplzndRMxtIdXHU9I657dG1FR60b6j3e
         X2mg==
X-Forwarded-Encrypted: i=1; AL+hErHJSUpRXogqVVpBWiaz+kynvnpmTbybRvttih9ljiOtO2/VrDVodSknF+6tF3oWAjZ2+Dk3k1KzTHMp@vger.kernel.org
X-Gm-Message-State: APuU4Z9zkRJBNiRFwy5ulX5UdvA6nHzok8GKAK+YiDXkyeunrlfbSIv8
	H5F6NQKAkWWAitkbBtIbKJUM+6hPZLHweI9o/R6MwpIklc/Bl9uglm7poFJjQqUyrtbNdNSjVth
	auXPXuCEGq/mTV0On7llIdx3/hR0rLm0wJx7j
X-Gm-Gg: AZFdTZd/figmleubrqYzyYUMGvCbUBcvQ2n15ouil09Uf9JxJ01FOT/pGTKzHuJexLR
	KHPUZul9EyK8E3QLHjbz0QfghyFZkrSp1o5oYleRgfYFjg5XgdgxUVIkwmvXdfj7zXwsyJy1o1f
	RFOkKEApfrlG4QeUYawUiWpIZtYSw1svBW9btEc5A7Dej9mvUYKv+26yMaUMyNB1MYmLRCzoqjb
	J6mxSqfDraDf5IUpqlzmzbNpV9J2a3+rJ8bycL7cTha6xVPrKV0eMXq9l8T2TbnrsS6QdDGfKUK
	qBbTCS/7Xcz0DgGwUPaRnYJczO+UnCb7x9r4EIExAC+MjS+avNbFo3Mn7EngOfpA4hDOS+cilwW
	8fH3+IoxvzGAIlt4dHQ4J4W6Wl5wIH6qAFuh+H/g=
X-Received: by 2002:a05:600c:4692:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bbeb8cf4acmr3681565e9.9.1796341694436;
        Thu, 03 Dec 2026 15:48:14 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbeb6cba6asm115105e9.4.2026.12.03.15.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:48:14 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id CB47334050C;
	Thu,  3 Dec 2026 15:48:12 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH v2 0/3] Spread rdma_cm connections across ECMP paths
Date: Thu,  3 Dec 2026 23:47:17 +0000
Message-ID: <20261203234720.2428689-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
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

rdma_cm resolves routes with the flow's source port left zero, so every
connection to one destination takes the same ECMP nexthop, even when the
multipath hash includes L4 ports. On a client with two 400G ports and one
NFS data server, that leaves one port idle and halves read throughput.
Patch 3 fills in the CM source port for IPv4 and IPv6, as in v1.

Leon pointed out two problems with v1.

For a multipath nexthop group, IPv6 picks the source address for the
group's first nexthop rather than the path the lookup selected, so RoCE
address resolution can fail with -ENODEV. This already happens without
the series whenever the hash picks another member, and v1 exposed it per
connection. Patch 1 fixes it in IPv6 source address selection, matching
IPv6 legacy multipath and IPv4 nexthop groups, and patch 2 adds a
selftest for it.

Leon also reported that Chelsio iWARP can fail with -EHOSTUNREACH when
its own route lookup picks a different adapter than rdma_cm. That
already happens without this series, and as agreed on the v1 thread it
will be handled separately, since none of us can test on Chelsio
hardware.

Patches 1 and 2 also stand on their own.

Changes in v2:
- Add patches 1 and 2, the IPv6 source address fix and its selftest
  (Leon)
- Patch 3 commit message notes the dependency on patch 1 and adds the
  IPv6 results

v1: https://lore.kernel.org/all/20261130193648.3170657-1-tmenninger@everpuredata.com/

Shiva Lingappa (1):
  RDMA/core: Use the CM source port in IP route lookups

Tim Menninger (2):
  ipv6: Use the selected nexthop for source address selection
  selftests: fib_nexthops: Check the IPv6 multipath source address

 drivers/infiniband/core/addr.c              |  2 ++
 include/net/ip6_route.h                     |  9 ++++--
 net/ipv6/ip6_output.c                       |  3 +-
 net/ipv6/route.c                            |  2 +-
 tools/testing/selftests/net/fib_nexthops.sh | 35 +++++++++++++++++++++
 5 files changed, 47 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.53.0

