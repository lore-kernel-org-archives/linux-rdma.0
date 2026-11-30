Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068572;
	b=y9oCfipwAtsxfYpXXpuQ1WGsapy3ZrDnwNnHNEGLP579UvvJ28Y8Svvxrl+5KCmpehjA
	 8hmSDs4xVDSRSl+41UqSZGccAVutXAyBVqhHtrsgpzpaF36aKOpZOVQZX6oCt0RQk/bsn
	 oe5ceojb3Xkq2us+2QXAoeJVg6jgBDSPFXO9ZGO56lA8SupUTDCvg8AtmGX6ljL3lsLmx
	 3TNNtJ+zUEyegwGkBccCqP8y7XnSTpeMGN4nCYeTUOUaio8S04NnUiDsutDZ0hGexHX5w
	 c9uYiMczwY+cxn4QoMSD934U6W7jUo8xJ7oj4xvsDfwd3b+0rKiqaXMdZaF56OC/Ieg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
	b=JvJRIs5dUhAgb9EEPpo6yP+ELPSDURVoRi+FOsZTs2ICJEWU7GWJ32A9gemRyd2rl9X2
	 oh2vOIDWXd0cWw0bgDsaMN9ElmL5637bUrHcuWTiL7r5sm4HYEgRuvwh6S4igss2dUk+/
	 q3okiFNjXguy++eu03UAFgAqK5Yf8uwtW8VFzFqxz9T72tXtYdwIdybB+jnS80kOp7xhp
	 CBCXli3YtzZx0MZ+jwzcPjkypn/YI967aHiYtcE3KRk1Jc2BGouGHsmLI+ozy3F/GB71z
	 wGTjyWaJRtFGxa7hshElAVilegAM4D+lWk5n5iZk5YBOd+5ZQm4HO5Q1gvnFEYJEsHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ybi3ppUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6D8606A320
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 19:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ybi3ppUP
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so5439859fac.3
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 11:56:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068571; cv=none;
        d=google.com; s=arc-20260327;
        b=S7V/+LAIgOdpjaTKQFkJhfP2UGq+ZjQ3UDXJblrxn9S8au6g0L66MPTR0xU3dX/dzE
         zPVJpUxouZ6YbGOoSLlD5q0KSSO7sMOMF5+hcmK8PJbKwNU8aYpewiJIhIXOSCxHEhIF
         BQtmGETVRnmvc9QdUrVnDp2vi2udJcoe4BcoAmZBnfTIUznKj+vEnSaMnSIUTXXG9GX6
         H/p9zagURgy7lCLAmtUmqoETsY7x0GULmOz7eoElWVbs+3aznJcwAYCohioOKkn+n64/
         aNTUJwFYk12bNMN6HEFpnt6Iv6RdPSCU9rW2aWCP7KyVzvCauXDPoRbgeE8VWgHA0qFw
         hHIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
        fh=jXfNqI66wk1FhpWheUxbRrG5NOvVevQLMge8F9l5CSw=;
        b=Wo3AULNzDl1cpjh8V9+fLNS7QVdHzk5AjPNVoF1RKpE647Y6FUPoaoFtuMFlJA/+e8
         OjTrCOKxv5K5UqjZP45cw6Tb/tmrG4UwjTtgafhfWtOCgCLxffjkUyAT2OdSuwOUCMK3
         M9SuwVu9i1bpD2OpLDuVeEZG+NIFvQWJd39y1TuYu9MPs4fL/pW4je110hIiKABqBrP9
         wQG5rGxsAGqdueYbDdQIPUz+MmcAeSFdJ9wCkfH/EAEdVpFwKHQ3jYVfThjdg7g9OG8t
         VVjdDOhAdo5ErgQFDYyIMciEJI5paSO0p/LE/9yUsjS3++KXLpv/RJE0CE4ni63S2rtl
         q+YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796068571; x=1796673371; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
        b=Ybi3ppUPYv17pNxqYpN+GfhV4WxbGH/ybhAKquSVbdp2YiKlPqj3u4Xn6lcIsEG4Ce
         HL1l4aLmrdIWYT+jEjVH7KzoZeXs+ICJ1veVx6aY/2xkdKyaIevUT+tIfOyQaOn2OTLl
         VCBPuJ1uCJzaatdgdEmHaPkHcWjEZamOH+sgEmB3dBhnV9DdjoIgxFDz72U+VkpWMuPz
         /N+Sxl9Hz8b/72MYLS1Fw3ur5DXWxcJfseg8/W3jQZ6STHrJ0PDV7wIZTVVTH4qbX7go
         F3j2ea3DQlif3vMRPHVTlMyQSAogNFqpRSmIZ4rmZKkUxK/23MaFhPKCUHwS5aRXpiag
         nDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068571; x=1796673371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ilbfXUILd2wMbGsWrPHngq4Jf/MQOk7KEPBDdwGBxf0=;
        b=t9pjM6ZmjjXvzSx6MunerqpID4drcKsg2iex9ptIfS5Zpjtt/qfI/D/jfUxPMHpn1a
         rUncRxVp1U7zygNaIxuLcYmV8trUXXJgFTv1J4olB6+oN8yjFfmLQSbPz8WXFFCojI09
         rOacGxy0HnJr52ak2JuQyaBji1EAtgK3R54k0mvMidi2s4Q69RNIiP6mIRfNpcbviy5I
         /hV4gKj90ytUDq56HkjM81rva0TzPxgVkFNsJk+sYVDHS+a0zI4LWB0mu1iaFkEm5a6z
         9Q8iCrkkDBoD8Ao0nx+Z2VL+NBQc5TW28qnM3aqulvXevW4vOJ8ymxBzJ9GlPXCPE5Jv
         6ZvA==
X-Forwarded-Encrypted: i=1; AL+hErEPn0wlYhmBMOlbE9nXJI/EWEf4ScXd8c6rNqw3XATaNiGlKmsCdsCKLP/pk2vWEGI+B5WI5IOXTc+Y@vger.kernel.org
X-Gm-Message-State: APuU4Z/YycOBhVK78naYrnaeMijh98/O7iaiELZ4aHYTMTyCSOoNhz3o
	/EGD94sWJ5h4Yhf/35WjMletS4OqMR59/HNr/HCyM7Li1YRBnZlPsSTjwASRinHxDKqor6yq1LK
	1A5fvoNJZJwLF7JNCSYnMm+UgyUoaJOmzTnOI5VMP
X-Gm-Gg: AZFdTZebt8DVF1Uoc25Hfc4S0lB7SkayXrKsAO3bxxj3MZy9IQv00657CuT0dvq/KP5
	3iE7v1CSlk9/ITPbbiGxy44mVXmEOxLZKpD00QXF1Knepk1brEbvk2sh1835yLtkYbn+8KoOJ4i
	SZMHB2rVUwbE22zbfOCyZbykAJwbLWls1fKfPCTDKnTZ+3yAYYCRj/TmKYrMVip6AXWV7SG8uYz
	EVwOicZ1fbjXMZaPCFJNeWnW95hzipo+QPbR6l2Smi2FX+I+88b84vTOiW9RppyNxufA8d+9ZKG
	D28O1UR+qhClCiysttg00JnSxFj5UNs8JTKc/1k41zUBglxRvR6KxAkhsO6Gl+37vkRjYqnCF+7
	SmN+2nk7ca42C52ZGDnXUqwat2fl6LYOIMbLflqGKAt6/aoaAhoq/0HA3heQD2BQ/N6VEiMM9VM
	dc/oV0qw==
X-Received: by 2002:a05:6870:65a3:b0:493:5dc4:e58e with SMTP id
 586e51a60fabf-4bc85eeebcbmr32935267fac.37.1796068570520; Mon, 30 Nov 2026
 11:56:10 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129174146.34295-1-yishaih@nvidia.com> <20261129174146.34295-13-yishaih@nvidia.com>
In-Reply-To: <20261129174146.34295-13-yishaih@nvidia.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 30 Nov 2026 14:55:59 -0500
X-Gm-Features: Aa3M54onjwv6sPKWtJJ6fAlrKf6Rn1qeg_APS9x_FFW21mSdW3AHbBDlsk94-e4
Message-ID: <CAHYDg1Tnn_V4deya5EorNG0h04Sxx1o0=7tkwaA6S68C-3nkWg@mail.gmail.com>
Subject: Re: [PATCH V3 rdma-next 12/21] RDMA/mlx5: Verify UMR CQ polling
 against a hostile NIC
To: Yishai Hadas <yishaih@nvidia.com>
Cc: jgg@ziepe.ca, leon@kernel.org, linux-rdma@vger.kernel.org, 
	netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com, 
	mbloch@nvidia.com, kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org, 
	davem@davemloft.net, andrew+netdev@lunn.ch, dtatulea@nvidia.com, 
	moshe@nvidia.com, maorg@nvidia.com
Content-Type: text/plain; charset="UTF-8"

+       /*
+        * Read each field once, so a NIC rewriting the CQE cannot change it
+        * between validation and use.
+        */
+       rmb();

Out of curiousity, any reason this couldn't be dma_rmb() instead?

- Jake
