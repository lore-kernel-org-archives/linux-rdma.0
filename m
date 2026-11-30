Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011806;
	b=e7NqMTWc0Da9ap5HXY1cCd/s9V97/6MJD6f6oH7636oGHLI/44rC/puh3LccCRSrlYIb
	 exzdWYUMwD/Q2AkCm7gGRAAgrqiwToJAJlOOBCkpL81sJ2h/cYYWRd8RK3orQoiypaP4m
	 6Om1/fkbh9yS8enUH6XD9GNr26UfGnCaZHUVjF0ODBSgDPFfa6nJVD50LMZuoU+z6slHq
	 cVwZkwjxmWOqTOeQkmDpMDNr29Vji2nndByZ+XhrpqZXsTIAeMdfkyP45qGM49NPgSTzi
	 ilm4loqf5qGFrMYWxkicMHxkz3N6qyuU8UQM/BPoQU3Y09MnurS2Jfb4jGZFWwblQmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kgy5KsEnRCpGPfi/oYp4I5CLDu7ORUTF+vEEZ3+0Ncg=;
	b=w36zYNnqU1VM3v+zi+jDGWMv1RH3V9ZQ8YhBeR3awK5GKzXUdZf4uvoXqLakcq5dlUrE
	 J3Yu1VsmvYfKWDGG1QlC7bj4uXDu5MbDOiUd1IkeSI5Gg75+ZzzpYswO2s0SZpHXlKOFc
	 TdVAABHnjK5D1BSetkmCEH0dJ46B6pEsg6B/X/zP3zCMba79P/W4loMm1OFIKdSymDpBN
	 WS1DPlblUHXQL9jzpkGUYBViUO5xSQMT5g1LyYRYGo3rsTkDIeZSRpKqWm4c2hp+OTdEm
	 nCiN0XyPuYd7TUtt19Cd7z+KoMfkWvjxNTZ/3xisajpvA1TClY1osiyguJFng4/1Jfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EQ+XCzi+;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4F9606A31C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 04:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EQ+XCzi+
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5430f70c827so119524131cf.2
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 20:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796011804; x=1796616604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgy5KsEnRCpGPfi/oYp4I5CLDu7ORUTF+vEEZ3+0Ncg=;
        b=EQ+XCzi+rLEXomduIgO5OSycBpkg8TXkvrlM9E1uWnK8cXEAOcXPuJv8ipz8U1DLRU
         VZ6wu6kl7AayubKc14rX1i3/Ngmg6k5AvWy5wRu8O+uANgOkoRbuDRP5F5G68LdeXfJf
         jIWqYd5as/YGpivA2bE5snEP6tqQB2ODTyfNx/pZJkXzIs/gRZO15xhhEsvZHvnBwjyv
         uK0OjujmriqEJCbC3qYyjHHxqxP3wJw2JqQaMHsnqy3FrUDpxBQL8y7kQHaP/doFZGbl
         ctt8hLilWaeHm7QPXWXzYLhRDO7ZUR/Tc+fao85tsfwsbZNmkfq53WprxAM8QcTl38fY
         yTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011804; x=1796616604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgy5KsEnRCpGPfi/oYp4I5CLDu7ORUTF+vEEZ3+0Ncg=;
        b=TzZiovvx4lowO6CYJ50hz+1dTP4T1k3L8ZiJ5PNp3NTrBMC+8pLZPFgDc4QAZPsP1N
         2nIWjy2/eMgChNbSa5RsfzTcx7eYDrxBB0kcuJy2YlF1TgR1Jw63RcLCZcyr8dzboJYy
         YZ/hbYnvDDMieYh2IUyf5D5o4X6G+6Bea5128uK+HECP2yYKUzpQb5FwxLdq6KKukwcK
         iHjScPRWMcWtYYNH43LP3pSgGTickvT0E2niIxHmrXNDvdBPcV1YjRyb4wpkK0s+542F
         dRpNi/7Z4Yjv9Bc62UMTCdvBGitj5ZjMWT7CxusIv81cUOkFRX/pBpW28WEaQDfqo8XP
         Lf+w==
X-Forwarded-Encrypted: i=1; AL+hErHhg4xEILNCe9j5pxYuqBDKmqz+wlgCuJS3r+r9J7By+lIfTfFyClMvtmuTXFOdmPQnwPb9N3jerdPM@vger.kernel.org
X-Gm-Message-State: APuU4Z9g7r0cnwjf2HipY7Q6BEEI8waVx/7NrPozl/rBgQVTnAYQLes8
	g+3sjK40mD6+6nF0eFRDcW4pAxJ9dB6X5Rmltr8gu34fgxxjlgZ412pmTA/1cIoRF08=
X-Gm-Gg: AZFdTZeRNhh9fW9mmgFZYvyHbdeHl1qGkDGn9lKp1zm0ezc830gFnGddZWA6zpFP7Yv
	sXsrOBeuvTKmpGzeCqKdbwq7D6LGwSNnT5tgr136JXaFTtZuMCAOTOxlUSnTsW6a5lPmbrDrEw/
	2psgz7ynNNbrnnTzircMxwqf37eW5L2wCDYctvkAPkQA1zC6RVf9XpPn77hMf2gKVnYC0rDjEz1
	MLBjqRV5Lu8xk360lryerikE8hl5kNFZjzhlR6Xf0MN8V3ApuDE35QKMKgN0TIBEgfAd6TWR2Gp
	piH6MSfKvya4MfTmC+VzkTTEtwaOmuKomBpy3XO4SonaH2bdiVovEYZSrqKm6KMGdc6H0dVdVTO
	oIPPZuwo0f627YpSWGr2YoPOiBWCHEsj1vIJn3YW/LheOFi5K08x+FranRZvFTv8h36xvh82UTn
	cPrncyl3CEPa042QTsSOlubx6HT6LY/vmUgcLdEm1cPReble9Z7KPh9XBxZl8Cvq8H22m15EM+D
	/VLTdiSItOuO/2Ux8r2maczNUhR6lWtUFOZVMunanolG8IN0aQk3Y6cyC/O6fHx8IpS3lmo2O1p
	S6SHzbKt1Mp5+aJHcTSVGwVcOxvbhBHXIe73g2joaHs/xCQuKMUA/b0a/TRCNBo4sUR2upuvDlx
	Uxeg=
X-Received: by 2002:ac8:5d08:0:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55d769e8964mr622347081cf.21.1796011804473;
        Sun, 29 Nov 2026 20:10:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm265881001cf.5.2026.11.29.20.10.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:10:04 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR pages
Date: Sun, 29 Nov 2026 23:10:03 -0500
Message-ID: <20261130041003.16909-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev>
References: <20261128140840.59003-1-bugs@stellman-greene.com> <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev> <20261129001904.79077-1-bugs@stellman-greene.com> <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev> <20261129135306.80838-1-bugs@stellman-greene.com> <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev>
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

On Sun, Nov 29, 2026 at 11:16:37AM -0800, Zhu Yanjun wrote:
> Can you find anywhere else where mr->ibmr.page_size is assigned a
> different value?

Yes. ib_map_mr_sg() in drivers/infiniband/core/verbs.c sets the
ib_mr's page_size to its caller's page_size argument before it calls
the driver's map_mr_sg. For rxe that's mr->ibmr.page_size, and
rxe_map_mr_sg() reads it back with mr_page_size(). rxe_map_mr_sg()
accepts a page size smaller than PAGE_SIZE when PAGE_SIZE is a
multiple of it.

One in-tree caller that passes 4 KiB is nvme_rdma_map_sg_fr() in
drivers/nvme/host/rdma.c, which calls ib_map_mr_sg(..., SZ_4K). On a
64 KiB-page kernel that's a fast-reg MR with 4 KiB MR pages.

This is from reading current mainline. I haven't run NVMe over RDMA
on rxe; in my tests the 4 KiB MR page size was set by the test-only
hook.
