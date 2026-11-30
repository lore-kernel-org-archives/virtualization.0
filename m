Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062122;
	b=gpRs6RXrbIRZBeHZeMyGBGU8znsSlVwvGwI8XTGqC5Aqvu01FtEaTzt865ZzYtXZlHXJ
	 2BbUiI4UYtd+udgFw3qbzHiQRfkBMZ8qQR8PaL/onP8dh9ogv401yM/sOMCJz1DpwuX2w
	 CjGtW5UVr2o2ukvkEAPIhqHId7co6ZEP2PkEjaDiFFzzCcsSv3dSSHk8P621eKFlikR9S
	 VJ6E1JlNPfkPcGSW11MMjwB2Y85yPa4IRmK2kXOV4V5K0lTja+aCd8JnDmWNaYd09MzM9
	 iLXdau3UXMcpfaZfdOIwk5v0/f/BPTeXB43R0qDHaphfB57eyeTJxRe0S1096pY767Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=dugYYoVJe2yZaWCpGBy3J0uTgCQ/EHNJE40c+EheV4sa6Z9PckAoahjdkcFBei/kMUZl
	 7z3zr5gkHjyhq1PQ1yXCeBHcfQQCrW+6DFhZgbMJeqYUQgJo6rkxguTksn+9KUVlGyQAh
	 /yJsPcaVIQCIdlb3uIPHUV+nwBByIiATMX38SWolhAy2DBD4fEi1SLnkgqQ0qT4qnadH+
	 mLLfaGwTgU1g9wCD0Q0VhNOFyeXU1nBAdgOa4/dYQZQvl1KG3G05uy8aWnF6zi0/cRQ9F
	 0Z5kB9Z80IV9uKYGlAufTg+8hj/63a2o+Eqoqm6IwBuc/fco/Zmet3V/HHiINOIuZzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SMSTVqvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA83606A327
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 18:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA83606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SMSTVqvF
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so237101cf.0
        for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=h8f6TAWM/XQiFsdz6MqE3CC/cHeWjrzvpfsQiWus53J7Y5+0lDm1j6d3xeq3L0VFHe
         fMr7ncSWzRdof+agjBmJEgHyRZf+Hyt+WBHouw+SKGEmU3ipFT1Ka/S/w21O7rct5Q7a
         gyyh3mqFvebs28D/b1vxlssCKtuyhwxhl5bnrJRJRkFfywkd4IeLD/pPNJd2BBlPZ5lp
         oHe/1d9GeA8xTwIkFcOIUAzjebcY+6Kfdfp0p5jGO1PaMKWAgL+kPfDCjDS4LFyi4VCc
         2Q1ulDtcwJsPXJrX34cpBbSDKZCe7exI9VQe+LkFoUw5V4EQWWNSi6pUrq6fSigCRT3r
         YvzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=uM4RD1HAltunWqVz3orXZuW2UOZRo7TfdC6TOlK0pmk=;
        b=iOKCd2ukMDZV1Q4PKgIkrMBguHBHtf+NuIiCrwIr+ZCZ1BtdkOaaudur7WkV96DDf7
         95ASwEZPHnioeTMdgVkuAFSgg49hQTRgI6sEymnjySsa4HowaTbejeOQ337r9Bl5WlXe
         v09Q0J5OjG0U+jzLECPzqK0N8kKqKURgfUad9xrJpqcW19CaUghhOFJlJmfY4meHUjPB
         dW7bmDiSrvS0OftVfyB7Xp/VNZKRqWBRL1YBWKQ+ku3EsWf+QB3i3/CIUQOmGF2vkpsv
         HUNkCAstdEv+zhy6DzCqoLYLUyHvrE4WHO2pJJ9cB4tDfk+gjTqKWTN5q5Wv7vR48HqB
         /qqQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=SMSTVqvFocOZn4JPBAMHUolmEPVhpA5B2gUyonZJX+w9Gj9nfIi28vAWe/qEiRYGVn
         wVgv0rhzRW5Bvg8ppMU33fxcYg4rNvLw9qpPhLNpLijfdcQLxpX+8LANANO7SA5+R2CW
         PLEvWoLOj7sA8eFBR5kKX8jEjSNeN0/ajNsURvBtJa+wjT1Kehu0DXtqGS1ziMefrg+/
         BKH+1TrRCrBob8PNxDAS8XVAHPcqsPnJY8uF3npbKm/xEWTFVCEDWAOzU9cj8dW7quE5
         sPSDZ5zSwRuUgHE4NgjmBJ4ow5ToVuA9+k6XiSCpHV+CrgjcXo/Xq3ocULKY/TPXOLZq
         Ha+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=TypbFIENKotsiqMqzwjIPMTBmIwahTCY934Nv/khfaqsm+LKrnQGEiiWWuCbLCyVjC
         RRwaJr7fHPd+GKZHnwkQnv34DAbQo2xPaqi0b4muIcYSyVfogm86Vohg7o2eF11m1KZm
         UcSot6wKuCavkJ18yWBC9dWdsKxe7guCyFuv/hCxi2cQCyWTocrHp1aPDw+/tDW4WvDX
         7rJ9RY0BfN/U2ymrx/AGBCLSbOLTdJ9AoY9MHJ8ZcEAEjdGn9fE8nWHcgff3aHKOKkYV
         E2JNuu5JXjuVg0milOyFBidKqyIgPIu4wuUlcYrpuHBp9tKLh9UzmCzGc/lToOlFeEc1
         7qGg==
X-Forwarded-Encrypted: i=1; AL+hErG8qz6D/6h2OyACJeY8yBzR08EW+9J2uYFaGWqQ7fRpwdNAzVwT0H1wHibnd/NRaGmBTwoIlH72M91+1foJIA==@lists.linux.dev
X-Gm-Message-State: APuU4Z89HsS0aiH/oUoJBeUNlnqcO2Q4rcSq27XBhsfuRYMsY8VmRV+Q
	RmOflX+DZLT4oiUvI8CS2k7dAQvRgQw0tXx30vv+21dpcgweHNcoi5ag8tf5w8R+QNv1cU+BYwO
	iccUNEGc8GcsB0l3DVZSr/iOmFXdGCS5N7SJIjCLZ
X-Gm-Gg: AZFdTZcWtpg1VF/T7IO9PJ3l6OUTDfzzeka+/+Pfq/hrhTbv7weDUNV/5xKAcUPprHe
	2Fr+ScXC8dYXKW05fkd1cnvlYRfweB5qVHY4hqkQy2wDZqpQXEv9+SZ4ZXjzDP/h0WQYpD8Vzxi
	nKhaX8ESX2cvahql94DpTG7G/3+9zr51TgAF5xigRXSgmn12crQc8opHXWoAPz/CdLOqQbOpCmB
	NFndVX1+9QUPwguhxiV1OI6yz5HJCC0/m+ZQ66zvGJfjVWwUoQcMXzNBFVMmMT+/oDqJlqaD15K
	vYu/VwiWQv8f8vwJqSY7l0J3cXgu0zbKCreHDkWxwUj4GTDxRCu07z9A1c7+tkRK581Mb81Z85n
	VooKF1l02VgKLDaBFhSF+Ee9KyL81fgJhtMJg5ZaYcLR6Y3AQ1O3znOqwH19i4hKUMxqQOIc/qD
	/2yW84e7p1pTIRlEwUdw2bIM43+Q==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
