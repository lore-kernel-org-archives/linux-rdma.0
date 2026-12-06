Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=OASPs5pprgDVteY48o9TAkPFPyqOtlnrw++Obm/H0Fgmh0SrdbVGvBCAgCCo5I+loEuz
	 d/d9P585+ZMPr/elxqDsXzZAk2OO33GZVPx9Q4oNXCPIY5ThsDZl3XYqGIu9680CC6Va1
	 oFFqbKsDfoP3iAY2507xGUC26ZCkcNiRjoY2towZWyJbGwegKCydV8Sqaq56v0zEfM345
	 AtUrsTcLoB/VP0WAod8ow8J93nc7i6YobAMRPe6L5K/r1vhqR+rDDwlyJDW/BE4Y+fsjr
	 mH0u/wrlvg3v3uzpEM8DLpZOgc7IoWg2ZWarHNMWiF486gA8MRC7yK3gLx0d5wg1Yag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
	b=Baqa66QYejkyEgjSCpZOyefa9H8ZhlRCubRFlzcbYeew/bdEXPcOllN4SHParOFhilVO
	 nfAn6yDIoDlDIU1l1BBPsv+iB1TGoA5KezNZdGsq9svxzOb86erZjSdLcB07Uelc7Ik4I
	 lb2nx5YtoXvK9JTDHclmSuYtIOSzCjibN4VNOFWTUddkTbXcQaCQLLWK4lDq0ifNddqaA
	 /gguSnPVJGKORZ8W3JiNmMrmA6vOM5H7mvEbrou/LI99YOb2J+vqQpsFioKkj7UluUjsW
	 VhKpyaJ8bIt1uFE48034UA8RkbSvfSpvCeR9hPaHDp1wqB+FIH5mY8rTN/yHu+fizPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A454606A333
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 21:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A454606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so368401b3a.0
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 13:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590881; x=1797195681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=uYl3RxcCQXBbyEb1XluWn/QEXFdOlfzhW0SsFnLqUQYAUdatTjD0gnxsy5at4MKwLB
         MA2plLu0JHD87LfakH6U0badOzYgsk6sBx6RIFZaSi1t7I+kgscq95SmOAsnczoOoz6e
         qRvkXIrz39Mq5TdX8aFlCdmNT5Z9kXpKHuomlzhYWDWikaLfLlrhypo/YCR0JnDVqBvT
         U2qm6ZWT28LO7MtZfV87jEJkQdUJfghAVlODRCOLaTXPZIUJQTqkIqH3NWkRTRJ+NxWZ
         MgQ1YI4UYbqclQpQYWJXCj0TLCXxB+EcXYPDnbPHqxcnfxvC4TjfWBbPei23S/wQUx/9
         Tq2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590881; x=1797195681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=yoM+0VajYiWJwgHSwaRDIWll0nIp7+2lXOk10xoAC8nQ5TBemdNDa5FbdpoZfrmZwR
         HZtf/Tyjo3Zg898MU9XDbKde8tHitJ9Yo5FAW73yocRFuR5wUFl8Wgd3UOffGNGa6aVc
         IHXk51f6T42szOzaRYdT+0ThGF/VhYS/FE0Wl0xD/R4L9zPcvVa892YAP5xcYmsThVFK
         fGLWN9yHfYHEgqxtaWWFvIcTgPbgEjIX+xZ1huIb2x8dxb27U7My4OWjyaxamfZL8u9e
         5oWkrEW+eRN/0wqGysGdqON+XH04dupVxuebtkwZHjKDCvGnFh+Ywv1W5pwCXsG7QMQ8
         qubQ==
X-Forwarded-Encrypted: i=1; AL+hErHlI0QXr4fopyZCgbhJejRSI1pbTRuI7AFpw61CrKu13ggegEeZmZG1QPex1kXvSjcQiQQQs/Be1ux8@vger.kernel.org
X-Gm-Message-State: AB4q+uHldprsWBdfmX/KtJRwIAyYEYpK2mtDb9dp11vDLPYKPRjQwT/n
	7CJXFAPSotBYq0/C51VTwBDQUyFNXUvQc36/UmC9y+L9Vi6c6vX7mrJVMu2y5dC4EYpGWnxypT9
	BdqmzHlNeUZqJDDj8wpYscPL4ut9OVBIemZKC
X-Gm-Gg: AZFdTZeBce8YHf7CGHeMF+j/6oa+4LRbjC053o7o93pfEP7EezE9k6hPtESu9q1d5UA
	RTw5v9AcCKHFhxCECMQ0DiawZKWDsE+1C5hwnFKr72GTuMNS8QEuShvmLd1BnbvidDUG++ilGrX
	nBw9l8kYIGEfPXkmWEhk/FLTMlF9sxk4KAzSIJ0vsa508tR3JNj9yGfqdBD0rlYEGqFCWE12sX+
	3QW84ctKvj7r4t1znEH3z8AzUr2mbJur6dVuCy8aRn5kPW422Mk9eoVPP7/ECJpjK5SduNpbPsn
	NC+F7Thci7Wn7OIHDNnQmd0vV+W9YhI48nY4QFkCjqadcpU2ZJ8Q7kAS4AqjcejfSqA0kx9p2Wj
	W+fjwwQWfMbzmKUiiq72mQTmXXI8QXK0m9fSy2Jc=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr6984807a91.14.1796590880723;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72ff2b4sm8237295a91.0.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id DA9BA3417A7;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022579-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-250816@kernel.org>
References: <sashiko-outbox-250816@kernel.org>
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

> Setting rc=$ksft_skip and breaking out of the loop so execution reaches
> log_test() would record the skip and still run the remaining subtest.

Will change to breaking with `rc=$ksft_skip` in v3.
