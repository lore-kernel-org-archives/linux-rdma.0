Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135873;
	b=d/l+eO2helnAWdRGKIY4Nx063QFx935g0Lgs/Jp25hYe50EYeKvD5BQAP81oWAZMNHqV
	 cK0F2BG0BUuojujwgg30L0rM90IGIm1YQqkonbF1lS+Dxo79xTId4A/ZGuCRlReTjoMvm
	 NBxVYPwBxjDP3WcCQ2zn0OCyLCYuhEqrRYA4ftZdRoNi/uOYdhfpzurZoD/I3Cdcb5hH1
	 KBZ4kdfFPS7V6eRACP9bDEWBahqD1YU9JhAdC61k0SuVaF5WaVRyIazVxGV95iSgkZbFf
	 0kxO1LkTT/UmPNhp1l8Fr66GWXE7Vg+suJmKEn9lAcEgpVsOp3ge63d080gXgpxxDTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
	b=OL9APIEphNmKwSeOpJkOjSoolg6EP0BS9An1AW7NDqxnh2I+1S80rxW8FW9WI74txpRk
	 LJ2y1KF0X3r7hUe5T0Be0kB3Fo5A7poEvjk6uy6OkVy2OHaTm6YOjYtebZIVYZmFafNpj
	 cTg8Em3+ZgVPwsnOliZwerTNz3+hou6vy4Oofkx97L/MfY8JSlKvu8R0/780aYI2bGS5a
	 KsGDtKbpNTJigfab5MfHuNP1j5I/QnljBEEn6Xhjy2jwhRjV1Bmu4BtqHrX7TRHoSVx3E
	 csJQElaWL+gWHjNiOfHN5k8e4MXJcleVuCbTUJUiBe+5bFvqkJs6R8suNKFC2mjbGLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8BF606A321
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b92f9a2d8dso12798327b3.1
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 10:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135872; cv=none;
        d=google.com; s=arc-20260327;
        b=leyqd2kmu6xSV7T9LTqB7rypAM/9XCxDZF4rNTPD0FHmX1npOB+3vk2Mor/qKaHzqe
         H88pWBsdWrKRFuYt3PLRGgHYhHmIzjOUHO32aj0sQsRp1X2d6sUFaoNJZ3OM9O3+o0jp
         oKIikDtcJFCtLDR5BQUSwQtgOG9PeH6e3HJzC0SEuyucqwvY6ZM0/5QPQ2yM2X+QVFeJ
         BLbNPyiRQK6vGx0ugF3gfbtL8UaBldQvpC1ZHI8iNqlQMEkGefHSo0c+ngQ5ITcldaY2
         WHXmbj/C7M7cYcg64UJC5AoYH+M125eop2W1IyOeFUS/jN7KC+1JnW3schWai30O8/mJ
         G1ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        fh=udbc/kROUGUXdzIHmzu626/sGrBT11WNxU11YbWJsEI=;
        b=TMxpIXiizKmk4ynJni7b4Wo/qRLU7dVarX2nIShSjOH63iS0RCHLaNixo22E4/wom7
         gC+lAI7XPO2H3Lcwrt6miBM/8Wqn2qsGvOOLYmhmCDmLSw/q1h7cU7JYGXGe2k5D/wM0
         fZHf4vUDOP4Dk4EJnIoV4tH/QjGpaLTFovF8BMdbpqw1AB5NpeUuiPoZMSbkUZ3JnmTJ
         jsrFDPtIaoGaKRj52xdCCoqrWKKn+1P5S3mqce1D8xLVQyE8zE26htb0vAtub/w0siW/
         zhfwV5aiApOJuCnK97sIBF5VgpU52zAMwIYgGp96S72wJ/HUroiAgTw3DeIfdkuQ6+1o
         CF8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135872; x=1798740672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=iL7nv848tueVXtia8tjMAJmSYGP4hgAN/HwTVUa95Q663L4Ber/ph6fecsneuxiM3Z
         OtXWEEUOMTFcOwMkpU7sN350in98CuQQb0nv66TgKbKfTTneTPac1bCIzIc1Tz5uIOAh
         m3Qys/vaBXBIc6UQUVbNBMStbQ0eV+FexANd2/bl6B/bjecin8nkH5gYLyPxvFtNe8bA
         rY4gosiqxXDaUIMqu/aYu2QzEAZuVYd6mkI3lrGIP1qK3AHZqHhWmJJ7DEk6gTpr3whK
         PQYwo2HYjL5grb/9zd71/qNRw7f9YvSl9vzGM+okuN+wOC+zhWNO9evzIFS1aTEWSohU
         nA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135872; x=1798740672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=CMawSmtmllSWWdxVsOgQwMq5hiIFpwpyq04VloXTSPp1sh54sq9botkq7NYAV7oXbs
         5Ntr0eLbJg2PbWfGRgZv1igPRdiD1g4peP8zIPF33/xSR88ktAMj1cqxchHr5gEP87Km
         F7md9mgZlgmIpmjl9Xod8PB4ZGHz3GGiCh82jE2bypngkqA1S6jEvpLRXki34B3t5Azp
         DLxvPvNNlErFp5na9ypyeAvgMxfU/czduzDK1xYb4qwQVGNI8eTerTHESSagd3fywlVy
         gxFE+5qPidCfSi2l5a2+u/RsQTl+1lBK+/liUjE5a9R9YzBP43GA7QQL2LcCrf0buEca
         WZCw==
X-Forwarded-Encrypted: i=1; AL+hErGgXil5OCIlTwwxKwCfjIYhPf8zs7rXcP0RadS4cJsbGjNAZ6Xs25SSg2lMqa/00pvt334JwnJE8msS@vger.kernel.org
X-Gm-Message-State: AB4q+uEwXYtWKcEgYpXI58EotIyR2HyhnyWx+4oDSosT5fxjxTAoEh21
	onJ0CpZHvEN6us0lcT5JGBfzI4S55LgwH7GNs+2ucZfwYDbAxBiShkUWQL9S9e5wwYhYEptuvuf
	EbkL6bJhe6rUX+kuyyqmzmgBTYKaLA1E=
X-Gm-Gg: AZFdTZcThwz2iyeLlWC/6tb46+/TNWS4v4vM3/xcuXEjCpV2o6nAq9OeBy+Irg84P1+
	0H1mGk8yjD4QTeQVpljOfDI/9PNjIFhC47fX+VNnwe55qiwHUO/Q4wkCnyIyxpGJs4L1+94Mzn2
	039SGuK6NyYa8dsevOLLV5QOkvbTztp/oMLnBpYkz4qG9pwaei/uFlUfKzAagzUm2fNrbaDJu8Z
	LLzJi4BGkgT9tUtmH3oKi5pGQ+sp8yiBmJ4pNin5i0qG/+pALJ/ebZcL65vosWNDwlRTVXIz5te
	73wwxMEWsyasIkRtaVlFWlXs79Vxx+RWdiwdsadjN6bc59NtYtS3LfO0k74G31NIhkTi/nzfAUn
	l/9syxdWWKyiagJzuJKikLsEwIW72YOwZzJglzpUAU+0+7rxlPOfXcG18/HI4zsTGVPjDx6eSEM
	MUYTyFO7K6qxuWK00=
X-Received: by 2002:a05:690c:3349:b0:8b9:cc9:eb1f with SMTP id
 00721157ae682-8b911a7829dmr37110537b3.28.1798135871788; Thu, 24 Dec 2026
 10:11:11 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190050.2063989-2-bestswngs@gmail.com> <20261224053439.95347-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261224053439.95347-1-mjambigi@linux.ibm.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 10:10:35 -0800
X-Gm-Features: Aa3M54p22imoVNrOfbQUwTkMzv2Zev3m3ym1PmusVRAE_-onK00YXBYJ2lbnR9w
Message-ID: <CANgPUi3y2Y2wGyhdNnYu0rSTF7z1KL6t3T-jvLmgeVBotgV0YQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, 
	Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
	Wen Gu <guwen@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:34=E2=80=AFPM Mahanta Jambigi <mjambigi@linux.ibm=
.com> wrote:
>
> On Wed, Dec 23, 2026 at 11:00:51 -0800, Weiming Shi wrote:
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df321..499a2473b79b 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
> > +             smc_cdc_msg_recv_action(smc, cdc);
> >       bh_unlock_sock(&smc->sk);
> >       sock_put(&smc->sk); /* no free sk in softirq-context */
> >  }
>
> This closes the reported rmb_desc UAF, but the failover_validation path
> still bypasses the new guard. smc_cdc_rx_handler() calls
> smc_cdc_msg_validate() directly for those messages, and that function can
> queue abort_work without checking conn->freed.
>
> In the close path, smc_conn_free() holds lock_sock() and calls
> cancel_work_sync(&conn->abort_work). If smc_cdc_msg_validate() queues the
> work before the cancel, the work can be cancelled without running, leakin=
g
> the sock_hold() taken in smc_cdc_msg_validate(). If it is already running=
,
> smc_conn_abort_work() blocks on lock_sock() and cancel_work_sync() waits
> for it, which deadlocks.
>
> Can you cover this path too, or clarify that it is out of scope?

It's out of scope here, since checking conn->freed there still wouldn't
avoid the abort_work deadlock. I'll clarify the scope in v3.

>
> > Reported-by: Xiang Mei <xmei5@asu.edu>
>
> Please add a Closes: or Link: tag with the report URL here.

Sorry, there is no public URL.

Thanks,
Weiming Shi
