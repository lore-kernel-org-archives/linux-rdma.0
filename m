Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540264;
	b=u72aIVbqbuUTymUjEuhdzofCSejwvA2iugYd5qhO/p6f3bTkrKIhRx/mHrZdFxXxz4v8
	 r6ntHf2iy6w02wwR+oFYOFfz38TUAoaG+qA7dlE8pL1XrFNpPaIFiZV/quNQ1WJ50G6ns
	 EK/QAArQMVJoDqIprEzd0McPzQ71GKoHR/uU2vZnXh0dsVKdF0FjTIKhukUPQh/WTvYd9
	 MG5L80vQxKc3WWI0/t+zLmXOnrWiml5MetNt2DhWvav0gQSq9xnDdjRQKzwHvwfXhczpz
	 TsTM3ECMhO5Px0c+kYu3CzNFECZreLVHlsQY/DmM8vzyELf7pD+ZM7cHz9V5H3fCR/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EGurHfOf3loR0hF8AXpXAo9PCMC8DOXBcFnQwm8b0Rg=;
	b=b4r8vKvFMh3Jylrgoaqnnb8J2fPXNuESl6bF6Y+s6JkkcMjtpRbTfz9XSagIvsAK8m0y
	 TvvxbliTD551wwC9/dhiAzJbjKJgPLZY46rfZVhjNiCCxh0gimdDu0TOUpskMSvUOXqXp
	 zmuIWAG2LzPtY64qatK0OXW84WeYT2kMG4XfCWXGS2dYOA9HFV9ZvpByrkQarxRDrS+jn
	 B+vGgdAgK0zNQ8g2Z2crAIozk95ExzOYRbVtzbqyuelFwJ4Qi3m3zmJVJq7vojSXRQrE8
	 KRFnSMQG9YNCfg2Cx1/3atGVv8K/R2OdbRC8EFcwTtE6EB8Vb4vqEwKYUIpV9CXrMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhgOCFnz;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23CA606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 06:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhgOCFnz
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2541544c88.1
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 22:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540263; x=1797145063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EGurHfOf3loR0hF8AXpXAo9PCMC8DOXBcFnQwm8b0Rg=;
        b=JhgOCFnzXklrpiZXtA5qSmbJknWuE2f6oytok5Q1E4KfCpJuEe5p1IGYkc+wjJi9en
         eACYWOg0F94oOvrKQ1KJskk+mPlk6l1E6Fzorcnn88IL5O6k7K4vVhr6StIHFS7kp+Pe
         iLfm4LGwKChs/5nIBmcD8kYxXK4z0/iPw4zeyiEP2gLzpaB8As64m94jA4GxQYldB2+Z
         cGjAmieWyyXoGlj+O/ZyLlPMETxz2QbtwQQwuTeft+qD8vTIDTk+Maw30l/sL1WTrH4c
         ENqJEv0UPuxfzPG+z5krqcj65Bp5rzc8Tgh8fVCcTHzdTm249BE/nlTn4LZIthKDg2ad
         +lJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540263; x=1797145063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGurHfOf3loR0hF8AXpXAo9PCMC8DOXBcFnQwm8b0Rg=;
        b=u8BClHCQpXr5QZup7ynPb/R6S703QQKAOY8azRhTyg8eWtzSquvRysuZtrVu8jw6+B
         79BwzRi2vmfflaU1fwcaVByBhQz2Q10HKKIj6wjDNChv8yivoV4Fcb8jes7HEYqYX5RK
         QN8tDr0HK7W4pR0UfYVWntfD/6RCgvWpJTeWzfyY6ES/zrP4pdxUuUhdYCUZtMhbMdoH
         RinZT/p17QtL3FS4/gkng0peIeAXUQWieFasmUqYhZ2W+31AYMz+GWpiEhCXtLoFscLI
         Y/B6Y/ADMEc5kBPEao3wGr8ERmWsDbl/AF83Whhs5nbgnp/FN/+O04ZeRnFy13KJT9J3
         dDcA==
X-Forwarded-Encrypted: i=1; AL+hErEEzyhT3eVOfcw1Qfm6XjCZYZLdjxxTwpvGJ0Ju3Gse0eFlEo6hTLmlhRKEtAWnI17MugFef2V85eAC@vger.kernel.org
X-Gm-Message-State: APuU4Z/+XYUk42I8tnhWbCTTjJTsRgF0lAPhcBWh3vxRKiENiFRbnKGe
	vgUcLiZMLkOJBUXMkEqpybnKUM6nkL8Mi1vK9/ceYAPtbleDfZ3whzTUfjfqZwdPg3vpujTA
X-Gm-Gg: AZFdTZd92m578dZH9HSrEghNKJp2+DXCaPxTCYjUs7+l7d1BsVb41uKVuMR7ST++sa/
	9K10CxwOPlnbgsDrP6a7tCeYxkagVV3reSp0RLLX0q/OTdIVrrXFMcf5+Fi1pgqyPIcui2olJNH
	OrmF22zkV364KxCZFWyj8+hFT2okEE+4O2wIwKrUYo4qg1t8g5Ona025skVTYcV6maNp6pm6mqK
	vHN51QcH82nqxa7ek8Zcuzhl4Cx8n7XpYrYddkY5lbbBsOPuEgWkcz8vlv96AVIUqOJ09aFavD9
	PfOgWMAxsAUwizCOKhegjsdLo3+++j7IvLox3I6AebS2AidRmDddT4oGNbvSna5vXyZq+sMr7hX
	cchAEl0ylJTqtKL+OBxGsvndTZdFaiz9l2PHosh7EgRP2xE88ZbZ8EJdYWOpaefSJOfclRpS639
	xUShmuJRRHt6cV9tYHywsNgzcx2BcYOKMSNkG9ORaCSe14DkrUgVLuhpU8YUaA3dp69tsdY66kt
	sQRrBmUA9tkwzltbmCyNRSNnJhu9RE3ImdVw0tLpwaTnjGTncHCspxwnj67kmBIFREdX2duATr2
	rDa8TXy6Is18pEPcSujL3Jf4nSCkBRMvksFpV16P+m5myos5zCQqD7mtqpqtGvf4jVZ0YVE9SjN
	qinFWRLkkhkIv7As+qn3GmunBX/+oR0CtMA72BNemiir53cPqTwUakgrj6RnbN5pMquCQYRFl/8
	dqhd24kfl/fp+WwztzlcTb0XvM5KwqerD+rv5bWmMm7sSWvoxJH2VtN1VMd3MPxx5v+B/bkQz/H
	XqXmKehRgtBQsS1zM5lF19qSLksYHb+r3P8Jqvy19ICgfsTl4FwGhU=
X-Received: by 2002:a05:701a:c9c1:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1b5d70ccb54mr6253106c88.6.1796540262675;
        Sat, 05 Dec 2026 22:57:42 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm24830242c88.0.2026.12.05.22.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:57:42 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] RDMA/iwpm: fix the port-mapper request lifetime
Date: Sun,  6 Dec 2026 17:27:20 +1030
Message-Id: <20261206065723.147-1-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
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

Patch 1 gives the request a single owner. Patch 2 records which reply
each request expects. Patch 3 uses that to keep the data inside the
request, so no stack address reaches a netlink callback. Patch 3 needs
the field patch 2 adds.

Only patch 1 is tagged for stable.

v1: https://lore.kernel.org/all/20261205144111.8366-1-danjwade95@gmail.com/
v2: document @nl_op, which kernel-doc warns about at W=1;
    new patch 3, which removes the stack pointer raised against
    v1 1/2.


Daniel Wade (3):
  RDMA/iwpm: fix use-after-free of the netlink request object
  RDMA/iwpm: reject a port-mapper reply meant for another request type
  RDMA/iwpm: keep the port-mapper request data inside the request

 drivers/infiniband/core/iwpm_msg.c  | 65 ++++++++++++++++++++---------
 drivers/infiniband/core/iwpm_util.c | 10 ++---
 drivers/infiniband/core/iwpm_util.h | 14 +++++--
 3 files changed, 62 insertions(+), 27 deletions(-)

