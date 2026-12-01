Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138350;
	b=TyLKxKy79vibrXVVdrMjMoNDvw8OoXGTkzB6eIstbJ/zmWeYgih/NfljaaFIg0Db0I2l
	 wUK89dSwESxOWp5H0lq6D/F6PKUHi+3dUPy1JhYRfHtNzpRKQk1T4K7M6bJGvm1gJlIii
	 VJ3bZm/PZhaCvbKGCr/sGf/k+BqwhYSNkwdeLXF7fC1wSc6yYs3fICfSUBFFjregvyQ0+
	 mTw/XCaOHRDb4+sbum2SN3CV/wRSOPGs9sVF/8aCu6WecCIXT424rsf8fQOyyZlrADw2C
	 9W3NzX+JnG6xZAuESLnDgUByyuuqvNqHT+mQyJamnU0n3awM7TE1VtE/YH3XCQrK+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138350;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:MIME-Version:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=9hV2gIpWprmmI6Yt3/e+6W1WWa7c3pL+S+d2RxQYxmw=;
	b=rPHjQaD5/uaNO5X1nGu0dyxhjNoVRtA+zAqwPkf0wBfGKme5iIyvULwyGp4LmWtbayjh
	 BBdUnoFhhvCzG0IjGl329UzvSEHO7QydbIT8zCyxF8rW4iscgQzAO/FsGsDBQVkt+ktNK
	 8tF/FdH0uLn1WfK3cF+zrmRbUk23cmKcK1P7tX5K3Slyznsqs4UqbXcmVEyUTmPf0tnei
	 OJyhVare7AHu3UulAM+hbLQjWuVgbbujoKTIX62363/xhrshNQ5xkLMEh6du9zB28UslJ
	 ngObIp2bIUtduWPgHk0VCrTqqB+WEyy1wsCIlDL/Cp2XuGlzGOTSkdaThYEB7V5ufsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bxEHolSB;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A497606A330
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 15:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A497606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bxEHolSB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9hV2gIpWprmmI6Yt3/e+6W1WWa7c3pL+S+d2RxQYxmw=;
	b=bxEHolSBqOfFN9dM9dH9C0uL84oS0kjlAfImhSl34xKbjx978S72cTl5RrBiJDgKOv1ny0
	1N9dNxFXCkWFmphYvcuYdgTUZVjNHnLbrjO96J+ps7IP9AFh3xTiupBZ/CIjfDelrlN58m
	gNZXtcy5+x80kC35Pxuath8UlkbGf8w=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-3NgPX04rNUSnzwioTV_zPg-1; Tue, 1 Dec 2026 15:19:06 +0000
X-MC-Unique: 3NgPX04rNUSnzwioTV_zPg-1
X-Mimecast-MFC-AGG-ID: 3NgPX04rNUSnzwioTV_zPg_1796138345
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48df02b91f9so7128563f8f.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 07:19:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138345; x=1796743145;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hV2gIpWprmmI6Yt3/e+6W1WWa7c3pL+S+d2RxQYxmw=;
        b=BNcQZOiQbWK+FgtvXiAtsu+/guAITsssEvFAm6QMjSuLZ4ZfzV8BVG9zNkdwYLse51
         7F/QBhyEhG/FNVYbnvae3L4ZRjQ6DcuSDiQQceUCT6L5zoR5u3WY7++64qh3ThgH1j0M
         lKinuz/P5iQdTZZQSqLD83B9S/59AmeaPv4kSjk09cZNRDWjhhUaU0zEs7Gt7C1qMUog
         CAfsbhxezYNSIiV21eM4qvLyE4qsi2l71n+wBT7v3zkmpYvC5GpLzy7nk3/tEKTD/PR6
         JNlXefK7HN/d7C2YTGYd6U0vSLc1oFJv0CYKzBPyLDBX2QYZycKzghKjWysqVnXdvdRO
         U46g==
X-Forwarded-Encrypted: i=1; AL+hErHkPaBb/DNazQqX5pFwu4JmjeV7d+GlC/kEWzQGn3H4kmMn7MkrqDtf1kd+CrO/NGaXHqTybGs/QR1gui0XmA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8tmO244QjqksE8gZLwE85SaabZ9WkZ3zqZkR7l94PohK1ZNUNi
	ff5k7PIT/+4Vo4ZdJxBBgFBmNUwSu+3fE2muid64usP9e7xpN+Dle8jfQbOZkCJntwvoW0ASc49
	iJcz5Sxa4ZjOaWTbOHbDuJ+AwA+yLMjuMPTk1Q60/HVZ6NPExB+900jPZBcMb3ZfYXWL6
X-Gm-Gg: AZFdTZdh7fT6/zZk/VQ2it00vPokikVhwIY5uyW1bHynAzU/9TQjfI6L+xdvtycvbo5
	jitGsWR0nQhseoJHAEMDqAVixIc2IEARYM0sOUVbNv+s4Sq6QiHftDPcTupsxVhVCcQKH3l1UpD
	o+3QyCT4TJpFqCeKNZFbctqu/Uu2q8RL1SPZX2mRreqI8kFxyV6SBeW9+9hNXqjATuu5JrGohDs
	XFcOjuEdORLFu2sl2ZorpgDF2yiERBm6819QEmHFXHRs84QoxJDTbTrFdLPDJ4Sd/bBaFx+BABX
	LGPscqUPjlwWVrtuHe1GyhPMS0axWZe2r1ytXeUxkzclJKGbKYrKdFLxOop1vCPsMIwEboD+5Q+
	LwL+wQz8oxt8yoglCDCvqkm8dJYELPsAnbwPHgvvJqHsuxR7qosmtv4xUcLjaOAX4M2vsLkG1wU
	FTPvMsF3loC0hBf4J4GDXZXeyIJuj7w1Xt
X-Received: by 2002:a05:6000:230e:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4aa4e01e2dbmr98665398f8f.4.1796138345143;
        Tue, 01 Dec 2026 07:19:05 -0800 (PST)
X-Received: by 2002:a05:6000:230e:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4aa4e01e2dbmr98665358f8f.4.1796138344788;
        Tue, 01 Dec 2026 07:19:04 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:04 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 4/5] fuse: don't take a lookup count on the root
 inode
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-4-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-4-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833795.1067704.8288161093911117458.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PmSQ4Ky1N71j7G5XAecfBK5O1z5hINje_HlGsZt8mrU_1796138345
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:52 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> The root inode is not obtained through a lookup, so the server holds no
> lookup count for FUSE_ROOT_ID and must never be sent a FUSE_FORGET for
> it.  fuse_iget() increments nlookup for every inode it instantiates,
> though, leaving the root with a lookup count of one that does not
> correspond to anything on the server side.
> 
> This is harmless today: the root inode is pinned by sb->s_root for the
> lifetime of the mount, and the only eviction happens from
> generic_shutdown_super(), which clears SB_ACTIVE before calling
> evict_inodes(), so fuse_evict_inode() never acts on the count.  That
> makes the invariant depend on eviction ordering rather than on anything
> explicit, which is a trap for future changes to that logic.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
