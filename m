Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798930;
	b=OINXjzhD7xSL3n4t6xfxZxkWgVBODe+rgBIU8G6Af1oCMawkFtN5lkCGmLi/pBWfMjyM
	 oNLumXH7eZnwz2gA9pP7GOniP8mZF7Bg3GEi+nNZpx4QVd9lDz5mwDahZNdvlMl/CLJbj
	 EUHiI+4EpA2eKMPpeNWhOlgHp2GVzVnJAJT2sjfI1bHWLVuGImRV1PMs8WAeZf+XaSLkt
	 Fvm/gTRWppufEF3BcoQVXQ3J+NQSxOrzPe6fv5TFpA5B6EgMzYoAkE2xbu/W5wzPsRHWq
	 b4/5JvThzx1LEefzAG4fQK3yGst3B8glKVtxwL+ejeRi6dF2TLXdYyFsf+hzOr6Dj9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yw0xkAGcfRwSMSFCIqKVnJqYOLNc/RhPjxfUwT7MjUM=;
	b=oHhV5OZyMxJyv5mlxx63jz/cBvjaUzYfHXW6PeqvCAr9dhnyYCDlimw6KSB2aiHs2qdb
	 U5kyCdEd3HZFxYydgNFtqgptulNS6hISl4wXGBYbIfFQfrCR3o6PZ8eZFhQ1mz1sKTLNp
	 9Ct4dUOeOU2AeO/vz4jWvMO4bkU90Vwzc+srbuqRZbcDyVoAVmDIvNDokAnTqEEYeyR6W
	 8+HC4dDdwcLgj2ZbaAXzMDSXoqKTY5nuFoLanaLwfApHmOHZFUlDXZYZ3zT6sgOc2JGYu
	 Y/+n3nx8OXoTa5q8zGazGiOARXi9Dj1aHlGzZ1IRb6PepjQxRaHTtXPBFcrAsex9dDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjHu1XGu;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715C8606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 20:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjHu1XGu
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso740488e0c.3
        for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 12:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797798929; x=1798403729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yw0xkAGcfRwSMSFCIqKVnJqYOLNc/RhPjxfUwT7MjUM=;
        b=cjHu1XGu0xkxRtbYWBxn0Sa2iTpLoGk/Xl7dYnSdxXg4IRvMtyAWgwHcczZdYlX1W9
         y8EcU0sEW2u/FJM6UX5QnccmXptYEAThaXVoP65YsetAtZvEmnYpdmCxKQlP4GsxY2lL
         heRch2eUxEYeApVi7JX69BLe9ygXfl3ghO5Y+6UVcAdAp/BYoBKycR6ua8HsASf4vD8q
         hqzU35HBpQQzAOE8XFIX5odZsjPKYDua4CvSNsW/U9fBm/7sUNva/ANcY8jD8Gt+5SeZ
         U6rIY4IZ3v/Ry9KqWvnsPxsb/1pUJHXNyZJ6xmW4khtz6AzX1tzrHUkbDPMcis5Hvqog
         2pqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798929; x=1798403729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yw0xkAGcfRwSMSFCIqKVnJqYOLNc/RhPjxfUwT7MjUM=;
        b=nRevgMEAa21h7ym2lvSfu3MirX7oiIYYy6sH6K3R15VMYP4W3dXhoHkXEET/kxPs53
         uBv6sVyLhNe6iKhYqFi0JfCQaCa90oV8VQqCUPooF0RSEs+D1IVkOq2dL04aNsVILzFU
         LucP9DRhvQDp9sqiHkmoYC3irzbQDOzSyV2rU9sSAPNwrV661Lyhh5Mw9mTAWav05BgT
         a+9Mg3GL3bzfiNTUaqwUUHXSI0F9g8BT9DH7Ut7irYmt+N/f0mro9uK/lSqdxIC6gqT8
         2msJb3t19HiyNrbde6PGcumaPAtqlM0J3lv4uVAqVYo782p/3y34yiVQp3u8un52A5vd
         V5LA==
X-Forwarded-Encrypted: i=1; AL+hErG0vsaHqwE3vNQbhFbWgeXSARdVy2X3VV+jkjbCy/0nB26Udvm0/59kh0MXDUdLjn+6lOa6oGjH4liv@vger.kernel.org
X-Gm-Message-State: AB4q+uFCe5PIGtDm0F/ejV+8LX/dyXEgRWlP916c+JcezuuvxnU6gotx
	2jKJoXVEuL/bZolo+657r8MNM2FozRvnPx79tNcEzWiJHNS5dJv7NDDk
X-Gm-Gg: AZFdTZcNR75eFRoOiOZg93UwbV/V9guSOHLo3DLFktWgS76GXg3puVYF2fUKpzGw+T7
	tjuUpa1Z1fpPeCcUTS+zAKwc3pirjma6/vHvakFoZmMSc4VUy29YzSeYcm0Z8ONsDigOKfBC0vC
	No+7qNvGhJgzwF2uzAfCsXbvmOdtdFCx6MvPIM+FQosqfEz+c5nFykpiYQ5LqxKytnA0GRLS1R/
	K7P3ItZdefaxsxyXbJh55E8RvkeK/ZaUAvwFhcQz2OAQ9UKViJIO8lt5VBcX74VExVE81gJOnWY
	pFjxcCAeMeDUHpwgT8BgTqWBmtOeDc1pSf+Ft6zl4uA2WEIOmuJSc1pvziJaVTrnC+Nr6heEoIF
	g9VM6+uee/mNWSZRErUWcavtqwQ8X3GvpMos7xjurJ3Tgq6nxt8vfonPOUOoVNr8HyoI74X6w6c
	tmy9EW8MlpuKpcu1TGAOu5faCi2F+l28xVvBAlHodXbRV7D55r8sKu82WGG1G9RRY7bTMwlHAcV
	OAl5ADHJPseJ1cGzEdV+/YC71/Tv2HCzeD5o6PjtaB/aTEwkJaCGfthXbJw/bAYTYx2kbfRFYlf
	z2V4pcINq29WlVQ4MW7zm0IOptfu0+Q2s0Qe4vYq+pmBk4R49gtdz3r427uNn7hZFAx8fCUgrG1
	z/sJbAs9xuZe07SmXDol6IM45i8J6fiNaKiEqsYpUnpRQa7jSEwpFTSXgQP3fCQmS4fACBH5lkK
	CsQhJz97+6O/58uZeIOSb4wg==
X-Received: by 2002:a05:6122:3281:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f1d8945102mr1369542e0c.5.1797798929293;
        Sun, 20 Dec 2026 12:35:29 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm1345906e0c.14.2026.12.20.12.35.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:35:28 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: leonro@nvidia.com
Cc: chengyou@linux.alibaba.com,
	kaishen@linux.alibaba.com,
	jgg@nvidia.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
Date: Sun, 20 Dec 2026 20:35:06 +0000
Message-ID: <20261220203506.46627-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <<LEON_MSG_ID>>
References: <<LEON_MSG_ID>>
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

Hi Leon,

On Sun, Dec 20, 2026 at 07:55:07PM +0000, Leon Romanovsky wrote:
> I'm curious: what are we checking here? Is it possible to get a BAR that
> doesn't exist in the hardware? How can these BARs differ from
> ERDMA_BAR_MASK?

To be clear, I did not introduce the bars != ERDMA_BAR_MASK check -- it
was already in erdma_probe_dev(). I only moved it before
pci_request_selected_regions() so the driver does not leak the requested
regions if that check fails.

On properly enumerated hardware matching the ERDMA PCI ID,
pci_select_bars(pdev, IORESOURCE_MEM) should match ERDMA_BAR_MASK. In
practice it could only differ with an unexpected or malformed PCI
configuration (e.g. from firmware, a hypervisor/virtual device, or a BAR
that failed to get assigned with IORESOURCE_MEM during enumeration).

Since the check was already there, validating before requesting the
regions looked strictly cleaner and avoids a leak on that error path
without adding complexity. That said, if you and the erdma maintainers
prefer to drop the check itself or leave the code as is, I am completely
fine with dropping this patch.

Thanks,
David
