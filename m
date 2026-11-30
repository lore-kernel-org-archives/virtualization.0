Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032436;
	b=P66+leo2tOiLfjwNmoZKyG9kgsRp+r8yRnHk76iD9Zu7wNVzvouV3EJWHipTRW7ENtx6
	 ZzDFGdZl7lTgX/5VJtrNidMmjDyAiiJY2YO7IFXp90bHpw+PcjwMbbVTwQNjDmOEdPoT7
	 7LW7MPJZzeBH4ZiwjsA8jufYNkEu6/wLmBXZszcPY82rY9gZ2v23fh3ExDSpWek+DIr11
	 XSUMEWujza5DCe5PatwiToIOVzxg1Hy5QVQzhX+gNMYMd54jN38XbSFERaxF2uwt4clkl
	 L0uJhu7vyZCOCEMLJRILUKKqWnXaNWMfmbVkjMPeVpsSKVfPHpLmiSbHSsaWIAu3RWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=cZoO9lBCsaJ8O9pQ/0/1x2Nzx0mw601enoUZyUUG/QE23NVO3KdafoRK3dOUYn7pTK/H
	 zEPP08VdZ8g0vSH3cD70Ge/MB8NqStDcapGYq06nJypHAsJdWqS3iNjiARUQk11Fk2CF3
	 /v4tN/9dJDWuXVLD3SQFA2zuIzpgSAPsUmBq4hCMkCxzoKeLsKPyrG7IAfeYlekJoaQgI
	 dtGcdJ4BN0qFAwep/CusuudKssBlhR7scVMAed+8Hvumovgy2H3m7Bdr/I6Pt8hxAbc8X
	 PypftJIEetpkbOt9wt5FeNGH1Kasmkcu6FXza4wJhfYSUIjTi+kf2ujcPNcenMlHoaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DvKTJkK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA86F606A320
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 09:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA86F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DvKTJkK2
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso784524166b.2
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 01:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032434; cv=none;
        d=google.com; s=arc-20260327;
        b=Wl1Fbxx5GlvwO0U1BDQ9JFqaZ60wny/iwggtimBlHAXF4qAkodRQozbP86q+7lUPTK
         VQjbWlxZD8uSHVEOtVED4/311R+0Zrf0RSCtD7DTwplHsiMXx5B/HqNNeObd0asoAtW1
         W+psHOUk9Mg2OZFZU66Y02JIE57g1xQj/d8X2UJWicqb9KZX12IVGVgUi30J4mGePQHl
         8GPnDdxUaPBCddSA1rO0XH2m+HrsOwIaBHLWmkMmZ3BiRMkDa/QxT+5UJygRhcW59x4d
         ZZoMo8VkU0bSPYbBEVRqfCkVT44vMDJvYHVsPwr7zyWfHnan104LwpWXe3AxQ7J6lHdR
         2ykA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=b7qVEM96aPaSINfJfRElP8r63OYCzuTAHYTEG7l5ZDc=;
        b=QBebVfqH+RmMvtFaj8l5rICjl3KrU88tNXPSgiGoV1+iwyaLQs7Ytt0aJDCy3WXkHQ
         zDxPo2rqpbdjD2Gj7ayGUkqzFrv1S/wPhp6Dhx0KWXEwuYXHLD1hogpoXxzWDB9zeaUI
         r/41Xog5O0C4UXSmUvYHQMRx9UF6I5P6XKUZ55Ri9DutfN+9suumCU+QvgilaDTNBkSN
         mF+4mwOpx2B4mwh6x2DGMdJcN9pqZhChEB7jBv9IJDkWCdAbMrz5QzaN6laOfjvmWsqw
         zS+XFqobmiV9KqNFFOPDnPOxo+8j4gYRfBXFZDYyD4J6RIte8dph7jZSUBLtdNJyc15b
         hC7w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032434; x=1796637234; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=DvKTJkK2InE2V8ROyynUNUzI6st6BgJJd7GIs85jrfWdwtavBz40zKt7KyVo4Cl6H2
         c78uUfMH29NO0VjOEduQFEbLye7KPnNUvoDel7ykZc22XztG2XPnQQ56RMU7k4cW0DkH
         gGs6IfAsMH9D3mpDLu/eIsn43IpOR2k/iRtLN1gohHpfYLoyXZT1++WgZgpZl0tfwXT7
         eg95LqMwygRX1KDYQe4egQadM0oqwUEuN9NGAtCR4W96FAuLpQtv84OEp+F4kclXX0hz
         fS92haLStc8RYmtvVVPxAGE5unABRNGtsnHN0JhAKaLYEzDeZ2/DAEq21mjavDekeTUI
         pqBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032434; x=1796637234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=hl9AuOf7B63+R8X4tpfaPHeB8pTC5v+bQCsmPN9DjB5IMZPVH5WvPl02MrbknsayxL
         nqj1GToNq320mRn2JZC8/h5FMnchId8/qDdmQyKwGLFT28JmKyiJl4EaCch2f082I/HB
         AyaVdOvs7AM6eHLa8YARGdDYzMyvoiqpt2vQUNWvdZZF4JSqyKYCT2yeGqBJx0SFEsul
         J/vlwU5d2zTF9vJIAkCpjOBEyo491tbSvaczpskObJ8MTgtYr02dVaNbDn3w2yJNnWhd
         +T/+SZRx9mzsbzDEWg8v3eFGqwWmrRJEp6sWOfjw5QpSNZy/6a6LmmniKrOvFB+tAnF4
         zDzQ==
X-Forwarded-Encrypted: i=1; AL+hErEGHzpL7oGyML8CfMZtQvjtAJlhHkWjnHc9r2dxnMxCFJzNHEezqaG42MI49J+a8b/nY6p3ZCQM/Ta5LjYhDQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z93VutSLEVO7B2fxbtk1Mt3X3O54uCaiZhk+1Wt8H0i4JAgaqoT
	tw2v2h9Y8Yg0hqeA/YW3r4SR0sXIUYBpXwXM4GQdnEUnnTYevqjPJynONrqi4bGNAnU4Z5egCLL
	P2NyBbZk+UDQPQl2jCETAnJRbKgFwMcvMdW1zPG/qcg==
X-Gm-Gg: AZFdTZcK8UCeyFtrYZOn8yjH91+cxOaKYL3quFhzsQjhd9nTKqT5sSo2jQ0GCklG1I1
	l36GTblrb/MNeXp65C7d0Bsm1riVBB1q3Gx4Pmi+BtBtq0kCOUF5Hfi4ued6BerST+uwnqylZ69
	FWCc+2Z3sACcq9fAdkE6YP4MmT9RvkVxiijXTStrclG6jtDsOENx3ffZH/SzppMJszZ5tHKj2h2
	7VGgfwmM9PbPo4XekTSDrY3pT42d6ttfod0lbJ5isXsj33l3//6DcM5fr+diBeip1UyEOsEO+W/
	viz8DlP0msFMneKLwO8bDeKc3g1i29kYWQAYlD6UvycEzRQI2pLiISGj2RLGAY47CZYrKxIZEQB
	p5fw+q4T/EzhxNtun5valfTVhI0Tlrw0pYhLG7kXAU58hi7pV5IOazL6GBcN0Jnb4yL0x2A==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
