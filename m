Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=upQtRbNyOzXtIlHdv3nxcStBVA3becdypLh2St0HXmzV1mtg7FT25FkeNDjGXja28RYX
	 gZ5NSuMVRwLA+GlD/VeUGCVJH30+3dqbRyi+Z1nwla7d3ryjEbAmSSZa7h1KQH4xPd0ob
	 jdQBSqF3EUDsZNF4cTZf3mu7Ez2s9U6imhiR1l/4HtJAn4faCDd6rbz19bA+uef8L0xec
	 P/jECqDGFUNsrEKa7roWljOsSHN2NIi9Nj+7C/mFThHYbzVesLX8Z9sSPrOClo2NqGO+0
	 jaeHVMmLEesJ2vBgkSA1qPox4dgsgWOW74SADHPyRtvJewixqiKINnLxifpvNflBvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=RwAgk1HMesJwqOaEXIZ3RWDeoE8n1p/x7+sjLi6svmkx/XoBa9QtNgnBJRTgcXsJxx0j
	 nfPPui+PmWeZ9pLhNlfRXuyIXLOlKUQG4S6MS7/WX8pjDw/jh8/sxCPQChqa/jdvy5xrJ
	 gP4n9IYi5ahvmYhOimPhckdEfpKRowoPWLAV2RGBjIb3ltZ/RhVRfL993uuVB2vWTCmtr
	 mKlphmOPFC+AjFwmnC6VE2XmyZ5fLn+Fhc3LIryxWqkXvpYdseZ70Wt87V5ntDifJK5+g
	 C00O/kBXQpfP06z57eLPDDtnD44gSZbBOTr8wHkE6f5CvL5BfBiiFYc6Acar8RTOYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE2606A688
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CE2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3055747a12.1
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LtTmG+gN4qspf3kQmYaMDRL2boWD0DxBF6sIkCx8vukyrDBzk2aRYUePfhddnEJGO3
         w8FYONU1M8MmmDy+k2Ewqh9KtfesKc0D9xUrD0tt4hedr7eZzU0wtd+CBQFrCBW3tGP9
         ng127MP0TUl0fWaH8Hlf4FljX/odGt2gusO6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=WcW57GfYBkEi3BnLAQMbIb7feP1KM6SEOha8ILTLKalRQrMggea7x1LSli9vMfa1qw
         cu1U6eXiwZ2u+1lzDzWOu/UzWspStSowdvPVyOI9fahEmiahyAdqNplkVDbyQazTgZ2m
         9uWUlA21WhI3JSGyzvHtgC9UQKByXCaG7Tn+9U4SehMTQTfviwypmCPXhLf4jqOQeIRJ
         GTlAaVcCQjKxDqeYmarVnZxZy0DhpbStrBwyOsmg6oi4CGqd+wyTwR6H4C4qQSWV/IZc
         CBDgOXnakI2vMPG3HNVtni/gSg79DKWijTta59CoaJYqrGZ3Y7Amy5nWPsQH2Y1/hXwS
         BAhA==
X-Forwarded-Encrypted: i=1; AL+hErHTDEDo9HTzy30G4WZZtJCEiP8TxFuanBnY0ZG/OheIrL1tsHNoM83J4Z5Jc6amNs4JxiltYF955lF/@vger.kernel.org
X-Gm-Message-State: AB4q+uHaAtZjYI30zZfX3RJYQqsidmtu/Q1Bozj8/OeVsS5UnHZv6Yl1
	mq9JtNON8Ci5ZShoaYDyxyp44wybG1f+dlwNiqIWsxS+mPSROv6Aq4qAWD39RnhSD7P3LDcmqx8
	wd1xdekE=
X-Gm-Gg: AZFdTZf/CxtqIc5+9Ad84yHaA0dYaqtbTg8RWZqqher9Y0JzWeHPkJj0SQ5AvX6tx9k
	8XvC8zpnLTtudL1LCIRXUO/JicsRek9GdMdBBugWf8JC2VVrLjIN9cYCa+MQ3MCQJfrT0ffW9sM
	r81/xCnATNGe7faEkcRGOKYuCB+W0DoKLMRwruH6upMMPC2IIPTXV4qY8kbLlhtG04nS16woWZ+
	rDUEGcsC2WnpCmco+HWjt13VSAguzHq181gFoFNdBrXX1HU5sBhY1u0gtxhTpRU+XAn1YxlKW8e
	7ugojPUyozMyESZOT81CON+VJFTvnmIXDvS+3x/lfvYt3y8n+pZubWzwtRYOQYDMz3LnQLFsb51
	5ubX1+4t8xPY8v4WkihzmpHnHUi/Vjae9/vQ1UMgj0Z/bJdFhj4QmFn8+TgqCHCUfIBCLLgudNO
	8JRlRJzFnQ9ShYH6AnhIL0mSZDHeNoS78LdyoP10S9KGxZW6RuUxMQoNuycMk0ShNyoL92ag09T
	bq4K9ybMwTB/SXBWbPz2PFu0opeJUGnylKnkc98CuvO8o+l1dnzypqxvRdSCFQqD7Swqgw4zXn2
	JiF9fEiPYwEv7BIGcLVFZvA1dvktyrAxDefaStHrmGNFLDWil4xA+iW+Hiw8GlLuFfZ1O3QRHUd
	ATyoGPTt81eDCSmINOa7u/DS9
X-Received: by 2002:a05:6402:2345:b0:6bc:6c5c:c83e with SMTP id 4fb4d7f45d1cf-6cb36444069mr4816812a12.38.1797628341604;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3531865a12.1.2026.12.18.13.12.20
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso422475866b.3
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFTcyFyZvBAJYK8KJcT7yGM/VpxLMWcbFOemT8PJLvqAQUkFhHu8utQfJlMqMQIDynEk4IGp+tJQ2lb@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
