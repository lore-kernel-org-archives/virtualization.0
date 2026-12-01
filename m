Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138350;
	b=M3xvRr5J6G4C049+HRmrL1n1KTOxZ+u4sZ9aap1+QU3Bv4Bz6bGFivBqMpEGU433Jvvg
	 X7mLpDNqicaYy3e61bCo/wZXZzQwXAIxSIrDunno9aw1hCXuW2EsgObO68M23TKx9EVqp
	 vTcUaBmMGhI12+1P2a5e1loqvt6pIx+bE8AkDB0cOd7vgkpBfJdMXyzGuhmM5Jk/0DGbj
	 b5UlMAzQCQaOF058qEfFt944+K1aBsu9IyNVsKtaPrmB41wa6RofN5rL0KaLkuhh7lxvZ
	 HmyMCHl2vc7qBKVld8n45y0uee5fVpbaTMGhgVWC6yFXMRJqsDHBd/ZzdaI54fkirdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138350;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:MIME-Version:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=RMc5atv0RXxkJzgw2Xnr0H4py1JhzgCR7+a1dgmCf3w=;
	b=t2cFbfGFfU/Os179UBaeqm9eNAj8G5QHrEYcZHQWhFgGmTih/tRgGR3+tsRzEGWuyXBo
	 EjUILd+C8ApzlpY+wDWU6FLaZyt4YCAB/vFonUzp9hOZMFXeQ66els1itVV/MSeGGgrNC
	 qfFQZFW1My1fRFB3Z3gaVPB8eIzv2VFNqX3X6Z0ywkwhWC4buB75apOa0HeDA6NJxCmkK
	 erfy4FzZzgeTtixi7vh+mWGmJRY5djfN5azv+ZEB/rbHwqJGWbdn/gMSierB0Bq//HpE8
	 xeJSfd1uoxwPN6jqPcEwQSs7GGZ0GBgSW8C4+nFaOEXrPQeRyEYCfB2QtYuPsqWaetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDXRN+vb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552B3606A322
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 15:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDXRN+vb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138349;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RMc5atv0RXxkJzgw2Xnr0H4py1JhzgCR7+a1dgmCf3w=;
	b=CDXRN+vbhuIEm60rPeuanx1jRoIfDwsOfEkmA+zLW+ltWi1Sx11R/tV8Kr8D5TCt3QOrEj
	RaJ+4mDa0KKKittUhsigQb7rlwN6pat1kBdaZXrjulSE2OoKvJYLElXVu4qAn2+aApq+Y/
	padnK0ZDlXAitOIpJF/xHzkypgom1HI=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-689-NfbjfI-qPvachgl5vrolqw-1; Tue, 1 Dec 2026 15:19:07 +0000
X-MC-Unique: NfbjfI-qPvachgl5vrolqw-1
X-Mimecast-MFC-AGG-ID: NfbjfI-qPvachgl5vrolqw_1796138346
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso13233465e9.2
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 07:19:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138346; x=1796743146;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMc5atv0RXxkJzgw2Xnr0H4py1JhzgCR7+a1dgmCf3w=;
        b=sTxnw3NkG/93/n0pD/YrgoNucOJRn2AgjVu3d+sDnRwMta7K176l8bHn//13TEXmtX
         D4posEjfuIKf0P7jdMKXGXnvwP+G0jp1yudHpE5mqrTH0fyV87j40SbeLil/y8UYhOKn
         lMawDKnFoV9iBX5+ftEHeLCZTKKsrhbThkw+4qlJYSJVbujTgBJsZz2M64WG+CF6i0QU
         eKxExj82uU9irUa3QH/kopQT26bmms+iEBobAUbLbp33DKRic/g8TmLR2hU2JCev6bb+
         eetsMMdQ3Wa/uA+FDmSuuwyDEBQ9qqaRc+UAhqsKrNkbyNMkRPjQfxqGkKY50aphNsF7
         eY9A==
X-Forwarded-Encrypted: i=1; AL+hErHoUml1seqLs8hfdKu0gyJUQMAuJ0jP31MNaObfLfjZzmU5heaIlYNZleUFuEND10+4N2gXW1DN+NWU71YOXA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/UdLvD2T6XXQmQGJXwEbvERbYFr/s4M5IBJUsLRdfutIYJY543
	zaFUKRUQZuBUs2JkpR5bLuQkfdvpV7zsX2e7yV9bIHQE4XKTpqwGlP1sZ7/MJzFmKVuF0JMhR8i
	XmEed9k8t4k/hBsAbqggYkZEmg5anVyoDjlEzMLwetrjB0jWy2I8p4GEKmkVODzvwaPA3
X-Gm-Gg: AZFdTZeFb19a8vUKwLJ1y/qpI7vEuxaIQU+zzYREsj4pfmy1gKcelOJ05KIiljyyg8X
	ACc89vseKNGfaeIPg6JvrXBzUR1PqMQP0qXCDH/NdYhtXzRNp9hqG8AbRVTk0rMhB6T6KuDj1Uh
	Dwx6wwMi07OYgSvtb99gVo1BBQckjQNTVNQ1+Kd3Y0YlR7cAfoHAPkJJhvh/i0JSjLlxmDQzJRo
	ENajQs4blI8sYM8+L5SeLkm6wKvGzwcnPCtkSObTS/CRxOGVZ9g026RQSpPyhvdcRlgt0UG9vfP
	pBWlCGvh5JZFjSbo4a3yFKY3U6N8TZF+ZCwO8Iib/O5Sxrx39aJFGoDB26o2vETN3RW8Ac56z5w
	03UDlgecA4AmZv/wEkEU7GfVlxll8sxdmKqau74quZYSdghKE3wJmd9h1O0X08juLS+WAQ8/l+K
	iOqZmQAQC3oLN/nL+/gn/9rFtFb1CpG2t9
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bb8880ef40mr939444875e9.15.1796138346166;
        Tue, 01 Dec 2026 07:19:06 -0800 (PST)
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bb8880ef40mr939444285e9.15.1796138345794;
        Tue, 01 Dec 2026 07:19:05 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:05 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 5/5] virtiofs: fix forget leak on submount unmount
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-5-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-5-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833795.1067704.6112154974039567553.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1rcfME8n4MCyslmu4bhId3z0iGYuBTv1nyKHYiB1RMQ_1796138346
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:53 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
> so fuse_evict_inode() skipped both the FUSE_FORGET for fi->nlookup and
> fuse_cleanup_submount_lookup() for every remaining inode.
> 
> For a full unmount that is mostly fine: FUSE_DESTROY has already told the
> server to drop everything.  But a submount unmount takes the same path
> with the connection still alive: fuse_mount_remove() returns false, so
> fuse_conn_destroy() is not called and no FUSE_DESTROY is sent.  The
> server then keeps the lookup count of every inode of the submount for the
> lifetime of the connection, which can be arbitrarily long if the parent
> mount stays around and submounts come and go.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
