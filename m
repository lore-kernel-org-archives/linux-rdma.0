Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798787865;
	b=pGaP9MP98u+xF/YI7OzsOOSpR7ycxqoX9WjA6hPPnPXu7CTGgAyKCsI5yfeJzmfVmQgb
	 sAJwnnKb8F450Sn3lwwQ+kgbcm94+g/SQcxlhBrdIvlCk01vjCkSnEYwkcbnc1k9NKkjz
	 zRVvng/9szW9/9zl1jmSyKMknq19q86jtjMcbGzOVal8UGWY7YgZubz3NmnHE9dX5fK8f
	 0pStRfBEW3Q4MI/u8mQiaxTcGKDp8h/JSEQLk23zR4PB/BHLDltU5yjReTx0aJEVLgQKP
	 k6PKppVmhwpFxGOXNqLXq4tfjPoRAk13N2KUhQVwi9Ye1Fq4zCg/QxD+wL3hJK2bQ7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
	b=Lw3/rO3IR+kmscP5Jc2pRcPdrTRfSPL47aOyylcZC9oS+Rxi2CP59uAK6j0xIlKbdPgg
	 n+yBrGVS5kujypZTyBpEJeFDMmCH2/dqXQes0MCAQt5Q1r58/NSqBSIsxhMwxL8Phjq8w
	 3akkJJkv2RWLnYz/2aay90ykkXA+LtqIVTnokkdb+pjqqV39rWHsFGjV8v34Yk0hbFxq5
	 6hs7HR+y1fTpAdqFN8Fh1ZkonkZHT6jt6/DppgDnE2GBwTQM58o7d6cKOENQH+3lrWuS4
	 x4pGg8L1Z8GZseTK3oxk+KsGEXhcc/Rh1QMNhUnStHUL5ce43lMQopJqkeBbbJrKmrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHuaTnh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06984606A684
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 07:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06984606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHuaTnh6
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso7679440a12.3
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 23:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798787863; cv=none;
        d=google.com; s=arc-20260327;
        b=ZDFa2fYF0L0c+NWlStsCT711owMGvi1io+EvtnQmtLUDv+9fGsjPT4URslIwCazo+f
         XLnrMVK5Cyp8x3j5Cpx7NZMuoF3eAMgliot7pLe2IzDaDuZPKGGkBjvRVm/g4nC0UO+B
         icnmsFwbMBH6gK/a6K8vdVIJCv21TdGjTgeuwpM7X39hZWSQaTSU7AAils2JGtQu11V0
         HPtkr18Wh4wlney4+PewBh40S80zpkoNLrSmoWlMPQKBwayTC5F3Wml0dAbdD+Ye1eg/
         WMlCcdwiHkBJm5FhanLMZD3hVlBhd6DyTH9yukoaDXnE+3JEymDZVSlfLFhCJbAwmagY
         ifEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        fh=+UTazsKn0mxGeVHFeLEvFg7wNWOxoD4Ki+AvdqyUv14=;
        b=m6Cu8UQP305e8XnWw4uGd4I6QebPFGMUrb6IalItpj9x1CKl3jOsYbU3Syy4zvTHM+
         oXxHOz8Uh41Ivomm0U+zAZvENjATbN4eR+KjU2vT3oBdAHdVinjWlfjlOW8D5UH+xUYH
         Gl2nfnPFrmvwp4OZxdfn+eZPAWcWBsMf3F72JxkTGrxDYZMyIznDohumPOE9Nbx1T8os
         ByuOgoQOhlPsw/afj7F3ZVunZbfWxuut0f/YlqerVgtmkLGoZNUhx3D6OFyEbJDrGBnh
         vTUgKrmoSFTGvets11GdD8BihzkdNq8IRgOYvIYkLiaCmp1reXZ7Teb8lgWY6TiYzJLl
         86yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798787863; x=1799392663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        b=ZHuaTnh63Dtp8v2+N/zKAhYCsW0FtRl39lqpp0n/PrXM59EULk0OvljRIu3OYY52+y
         LpuLTfa3I6kFiIJ7P0SF3362+lFKCEASDOEKoKUFIlog3OuZHA5+db/bTFSQ9OKEX2NL
         vHLg1e4RQfnPCWvXpp3dNkeFiGuslnOqOmV4PJoJvwZRCv0+oNIsq4eEUpZRHg4D8bgJ
         QPhi9kIGSXsyK1x++7W6F65iJyJEsBP+if6ZoF9WQAOxoqpjbh1DqCymWNFgeEwNNPBe
         ih1q2zPNz99STFQ81AOnjDu31Ufe3/egzatFx5mizbzaSdaznrZJe0hM1rK1ieFjjMWm
         ph5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798787863; x=1799392663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        b=UM5wKK3r/q7cKQAY9blzQMY48fjXhgk/ijdfRV3Ei2q+YGqb+RmOzmeTzihUB+ENPR
         udc2XJ/CGwNC7JtwjE4NW7RBnThIXe55bfpNEsc2Yf7eVau43iLbqReL2XiGf/jdC/OA
         xsTHQi18oor+f95UIV9pZpRW/T0TJVzP8eXjm6NDoHy+ASCURvm28YkaZxxFidE9C9Cw
         rw2Q+7lKn3gksB9daQvmmwEmzbuR/sORe8Ei7a5/lHjj4MQyDNFM07H2NmdXaP2pKMPL
         Gui7eJcjA/5x8wnxioFsqzrf6FZve956/QQAPL2ze5euJ849GEKYKvb8v3S7ydgD3Xwr
         Dtvg==
X-Forwarded-Encrypted: i=1; AL+hErEF9hf5lxSWUyNrII37Iui/GTVHwSTuAqKyz4+IPhreVwGks14zSGtoKFqxazAMSraJgJ/DGQ8oDijA@vger.kernel.org
X-Gm-Message-State: AB4q+uHQq61P/vrYi4ki9TLkaWtevsJUYxweSKQ10/CfQkCquLsxGO7Y
	+uHUdl6dvIKvPfF5DpUY3dLcpvKI9m+veQ0AbVLxO2h8kk4XmpYJO3KVIY+K3mz7QY+wd/uBpIz
	Z0Sw2U9HDY1lWFYIJmflPEdzGTZufW3ft2UV2rMM=
X-Gm-Gg: AZFdTZd8dhtuWG7wUiR34yU+s1uMXGA18gbl8zPmWomRsqjNEZ0T93UK8BfpVnsrFyI
	kLxgNygvgVLfkj49es1rseV6eZsXwxsS2dbKQsh37x2yx9hvmmTG7zCb7d8UGcI960I13Y+4IPJ
	eBrndvKyIO9WdgYjOYz+k/dNTig5fBqNc0wC//+NprTtEdycm2lMy45lNcW0TzOAFhgk9P72KIb
	1nKynpv0k3FfsFzEg99xInd4KhO2qCCXRBLIRKYaz3BaZjU+ez7Bxe+hq+l2CItlIB7TYTIcUF8
	IHP1VoS4sz5DGiwO3b8M0MI6I1yanAqQ8n31ILonr5t74oGdUPb08wa0225VEqZfXmiKqOqAJja
	uz53M1RdzFcbU7UgFoBPqB/yENzRbnnffdaebN3qoIq9QUMA+GRa7kEtY3Q==
X-Received: by 2002:a05:6402:5c9:b0:6e4:3e6f:c211 with SMTP id
 4fb4d7f45d1cf-6e43e6fc3ecmr283405a12.40.1798787863289; Thu, 31 Dec 2026
 23:17:43 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101065211.22132-1-zayy4699@gmail.com> <179878653793.3287.685754091335599944@kernel.org>
 <CAJYdxaprVgQPZ06WNRSk9wyZOM_jjF2qJrex8xSvwe7enWa9ww@mail.gmail.com>
In-Reply-To: <CAJYdxaprVgQPZ06WNRSk9wyZOM_jjF2qJrex8xSvwe7enWa9ww@mail.gmail.com>
From: zay yar <zayy4699@gmail.com>
Date: Fri, 1 Jan 2027 13:47:31 +0630
X-Gm-Features: Aa3M54qFwYbIPLljjMup9FReJ15s10yFukzH5dMcpXYWtOzV4ZFGHCmwLLFJ_xk
Message-ID: <CAJYdxapABGNLniyRmiVCPFeq53WHp2njnH8FdLtLssODF-g2qw@mail.gmail.com>
Subject: Re: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, alibuda@linux.alibaba.com, 
	dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The issue was discovered through source code inspection of the SMC-R
DELETE_LINK handling path, specifically the interaction between
smc_llc_delete_link_work() and __smcr_link_clear().

I reproduced the issue in a two-VM SMC-Rv2/RXE environment using an
instrumented peer to send a DELETE_LINK request targeting the
receiving link. The unmodified KASAN-enabled Linux 7.3.9 target
panicked due to a NULL pointer dereference.

After applying the fix, the same test completed without a kernel panic
or KASAN report. Normal link management and connection teardown were
also tested successfully with an unmodified peer.

The crafted request required an instrumented peer. I have not
confirmed whether an unmodified peer can trigger the same condition.

Best regards,
Zay Yar Htet


=E1=81=82=E1=81=80=E1=81=82=E1=81=87 =E1=80=87=E1=80=94=E1=80=BA =E1=81=81=
=E1=81=8A =E1=80=9E=E1=80=B1=E1=80=AC=E1=80=80=E1=80=BC=E1=80=AC =E1=80=90=
=E1=80=BD=E1=80=84=E1=80=BA =E1=81=81=E1=81=83:=E1=81=83=E1=81=87 =E1=81=8C=
 =E1=80=90=E1=80=BD=E1=80=84=E1=80=BA zay yar <zayy4699@gmail.com> =E1=80=
=9B=E1=80=B1=E1=80=B8=E1=80=81=E1=80=B2=E1=80=B7=E1=80=9E=E1=80=8A=E1=80=BA=
=E1=80=99=E1=80=BE=E1=80=AC -
>
> Hi,
>
> The issue was identified through source code inspection of the SMC-R DELE=
TE_LINK handling path, particularly the interaction between smc_llc_delete_=
link_work() and __smcr_link_clear().
>
> I subsequently reproduced the issue in a two-VM SMC-Rv2/RXE setup using a=
n instrumented peer to send a DELETE_LINK request targeting the receiving l=
ink.
>
> The unmodified KASAN-enabled Linux 7.3.9 target triggered a NULL pointer =
dereference in smc_llc_delete_link_work() and panicked.
>
> With the patch applied, the same test completed without a KASAN report or=
 kernel panic. Normal link management and connection teardown were also tes=
ted with an unmodified peer.
>
> The crafted DELETE_LINK request required an instrumented peer; I have not=
 established that the same condition can be triggered by an unmodified peer=
.
>
> Best regards,
> Zay Yar Htet
>
>
> =E1=81=82=E1=81=80=E1=81=82=E1=81=87 =E1=80=87=E1=80=94=E1=80=BA =E1=81=
=81=E1=81=8A =E1=80=9E=E1=80=B1=E1=80=AC=E1=80=80=E1=80=BC=E1=80=AC =E1=80=
=90=E1=80=BD=E1=80=84=E1=80=BA =E1=81=81=E1=81=83:=E1=81=82=E1=81=85 =E1=81=
=8C =E1=80=90=E1=80=BD=E1=80=84=E1=80=BA <netdev-bot+sinfo@kernel.org> =E1=
=80=9B=E1=80=B1=E1=80=B8=E1=80=81=E1=80=B2=E1=80=B7=E1=80=9E=E1=80=8A=E1=80=
=BA=E1=80=99=E1=80=BE=E1=80=AC -
>>
>> Hi!
>>
>> This is an automated message. This series looks like a fix, but its
>> commit messages seem to be missing some information:
>>
>>  - How the issue was discovered, e.g. hit in production, hit during
>>    development, syzbot report, manual code inspection, LLM or static
>>    analysis tool scan.
>>
>> Please do not repost the series just to address the above. Instead,
>> reply to this email with the missing information, so that reviewers
>> can take it into account.
>>
>> *IMPORTANT*: If you do repost (for other reasons) - please include
>> the relevant info in the cover letter or commit messages.
>> --
>> The evaluation is done by an LLM so it may be wrong, if you think
>> that is the case please reply and explain.
