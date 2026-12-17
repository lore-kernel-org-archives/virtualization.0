Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488843;
	b=VBFkyGBGxl8onUHAz11rD48QP1C1aUb3tTp5q8N8902LY7qvqv40XUv9bmbSpkFu5mjJ
	 txQUCzznczu9Db6alKi4KSt/7JJKl8tmnUhT7BVlPIoSHEUc8CeXs4k0hJXGz+p83++YY
	 z/BHPZS4qX0byVIK48iF3SE3g20arQ1ePeONaJG/Lzr12/ouTKJ/rOjFTM2qq9LhB+wtC
	 Eq10SJJ+3Fdl3+yCbs84UboCDR44BbBakwXUdN867VqtJeDhnmIWfVholcE1Fl2YRmGph
	 evdSHi0UlbsFCCAbyZHmdXCLcxzC0jjw3VzcU9V2/srbWUJZmnVTBxXC4WfbD96tHvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
	b=We81BEzLzIehks+PY10021QSBe9YfqYYnsm4DNNzGFRzImSnHlu89/gAJ0R2aWtYV8iS
	 HfqsfLcFw85gEycYKFwJmSqNMpUjVcBlzYZwdNX4gQV4SdrxoR3Zuzr+ULuOpfmhrAK/H
	 isPIgc94tcVD8u1l9mNL86oi3fuv+l+kWQy5E1Tq0g6cqX/DEF6fQFRCo11BRFFUhSWRP
	 8QH58YhQEOBiDULagnHacV+DGHS/3LO3fSlUgD2uI5sAWxcPyLP4TJve3h2cwX25LPp7/
	 4p7/MUwTpKg93UqjCD2Mq0FqjV5BH/TSOr6bGWx+PgQVR+Bqp0pAsTk4XJgv5qtTFZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNgxmr2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDAF606A320
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 06:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDAF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNgxmr2m
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56020306a65so169371cf.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488842; cv=none;
        d=google.com; s=arc-20260327;
        b=p+doI9THOm4mgjg8jUD10zf8P3HXaQ0vastMxplmcvZgYLKCmxIt8QgIkZvVWyOv99
         LqsNrn2qFrhIkfVbJ05291GRjOhZ7GKSwnZfA+C8+MC9kxeMw7YcNJvzWjEJTuMqdIOA
         k5IyyunQVSbtfePyA1PBthDvXvkIhNQq3esOJ2hT5ZENLFrIBXEiSESpVIYBur+GTTIG
         ash8Y7J/GLvQre/cSwv0+4wZEFyLqwx6K+zemVCd/d/LgTWMVnnQGwRoNFdVU6N4dZPM
         57SousxbGHulcat7FPdFbHWmzRJymnXxgjBBEIv5BcdNNrXYItb7O0TtLy7TLWXplyBd
         6BCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        fh=34NzBx0orgTSIUmokM3qKVWU5oQ3tM9CqRlqoy2KcTE=;
        b=RndcMk7oMlbBdfKrBnKeKK8W7GE92rqpgd/0hUNe6wJGAfXZQcmPhCftaJmjka22QK
         D39k/B6nS00mmI8I9Zc74DxhOUAUCKyGqAuayYpCalcpNkJwhmnhDVg9A0wyQNvab/xI
         KEolRIBB52f4Dc2HAC4AaV0TryUpRp/k6TckIKZ421ECM4MgTxgqQpS5KoICVXOmgcCF
         cVKtRNptWJbDlfk5K6YVkmEcBXEB83YmvvKEV6ZybG34G4Be7cQGvDwdmw//W8kOh/jK
         daCI8Zdp8mqY81lH0Nkr57P64xde7geXWyEWaSlOpQZg5uNaGrzLfT2mYxd7jgU+NeKy
         7iOg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488842; x=1798093642; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=KNgxmr2mQa0mlRXtOLgEbdfvYKW37Kqykctb/FIss0gWrnL2MlEGq4Zr6uVaZ8TvOy
         v/kaxXNImuNZXmu2c3BspbBsnipS2vMaLbZxAANX8AyN4iLE9V9Q3DiZBBA077v8THuJ
         CHsUPktmAdi6vfZtIPuaf5Xbk651lMOq6xDNiB7+D2VdvYh2Lut2s+igehCiM/3z6ILq
         +SpLD9cdRwNzHT/p/NFZHuowIPLotOJp38Z4K0yEo+I3eZUl2Bq3/7IMLSoogYX1J3pD
         s2Ex1NGL/vTPesM3QMi3S9sosF2jMsHpbgwy8vd7sAbGeHnUYXFmA9nVU/DmuVFoo3gZ
         4Tyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488842; x=1798093642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=fKXvt6XbnYRUYYOjfH47TXjQtnFYOU45PHGbMuv4my1N/GOlnOFD5zzcMwI0EkEKUY
         rBbLAbLzL2S95MAwWuFTHD4b0fluB1qMwKGh3ozsFl2hwS1+P5onuJDtiuwhvd5HxJF0
         cNXEWrP3dwnAZ7uwRGFH57sT9mhYxQVPCK71Bknh1nSmHJcF75jaEnhCpvSlycI12Fa3
         IF2qQPOiZEqALtpbad8+IRry2egzWJ7UxAh+MgBaaRfU03/MAquRvSt1+vSiU5Gmn6d5
         RZ0aBHOa3i2SHXfy2RqyvlZBHE7oSTIC2P4VOJ/rkeNYv4VdHfoczoT1sZvhKm2QurVS
         1CNA==
X-Forwarded-Encrypted: i=1; AL+hErEnXLZcrrktgnj5qt4ehosEb9WL+CDfP6QKbmBHWu7lbF+rFI179jVburaMVu8EGIqjgV+6ibP5RsHFeEgy3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEIaaoSAlZIe1wrvAYv5b0ZJ4I/GbYMy/Ou9fsWbMgkHRkvtgLC
	Afp/Gd2UT0zYGf+GXS7bFFh9K2fjjm9EzAvNpHclyOxo6fsFVzJHKNJb3wZyfbjtrcnJNj0C0K3
	pYGPkazA5ebJQUFr8J9ALPI+NN9qjnUIDBBbujE+N
X-Gm-Gg: AZFdTZfDwoojX7795IDPHQ+k3jWqzkq1/nbkUz7lEe0aFF6K+iFgkGN/ree6031jsdt
	rLw5zY6+49nya579DM6aIETuP3J58nRPfZuMJNlAH+z4mLZT+5zgLheTfQ3eb6+DNCcmcZzWG9S
	tpK+NHmY0mL3qq50VGfsgagiSa5+PbEgX1ZaCBasPCtkzXiaNSaId9fG/KfkX/Siq7kv8VCBx2g
	N+I4o3dYV5ix3HgDTi6qAq9GbTYaDw4G8TzfOi8oQsmYPR/A66BtMcwfhV01U/oBHokHzSzx1Dk
	ms0A/kpBG5r9/LDwL8lKT4F2LQoqSVEhGSeGCQJ/TvJeLeulhKRzzKJzObVB156Bgfo89H6Pz4j
	Gdn3mvoGXBY5GJlDIltkKKpvdVGWz4gZ38fFY3d5jIbjXzqqeZlzPekGregvClGz7lvllLCsoa8
	804rd4QX3K62VaF6w1yZ3PduamdSyuyb1BIGmvZG+eg01Fz6+6X3ARp9jaBqUUT5G1kMT/
X-Received: by 2002:a05:622a:5592:b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5604a1c03d2mr7489861cf.8.1797488841892; Wed, 16 Dec 2026
 22:27:21 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com> <sashiko-outbox-269889@kernel.org>
In-Reply-To: <sashiko-outbox-269889@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:27:10 -0800
X-Gm-Features: Aa3M54orp5QOt8cXYMSLfbyz80qV50ZkBHz-7r9iUZnkxdxb27Geko1w64Ont68
Message-ID: <CANruzcQFt3U5emrAM5fDN840sO7Jdp6iR5A4uJrJO7TysKSnYQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
>   character devices
> --
>
> commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
> Author: Sourav Panda <souravpanda@google.com>
>
> vfs: allow fallocate() on character devices
>
> This commit allows character devices to pass the file type check in
> vfs_fallocate() so drivers such as device-dax can implement ->fallocate()=
.
>
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..95ae2d2c1f075 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff=
_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !S_ISCHR(inode->i_mode))
> >               return -ENODEV;
> >
> >       /* Check for wraparound */
>
> [Severity: Medium]
> Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
> devices?
>
> Right after this check, vfs_fallocate() rejects requests where offset + l=
en
> exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node=
,
> file_inode(file)->i_sb is the hosting filesystem's superblock rather than
> the device itself, even in drivers like dax_open() that redirect f_mappin=
g.
>
> If a device-dax node lives on a filesystem with a smaller s_maxbytes (suc=
h
> as 1 KiB-block ext2), mmap() still allows mapping above that limit via
> file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
> ranges will fail with -EFBIG before reaching the driver.
>
> Character devices without ->fallocate() will also return -EFBIG instead o=
f
> -EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.
>
> Restricting the s_maxbytes check to regular files would leave device
> capacity checks to the driver.

That no longer applies in upcoming v2.  Following Christian's review
it goes back to letting through only character devices that implement
fallocate(), so the others get -ENODEV before this check. See:

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.28=
26328-1-souravpanda@google.com?part=3D5
